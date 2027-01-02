//
//  DataTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Foundation
import Testing
@testable import FifthEdition

/// Name of the environment variable giving the location of a 5etools source checkout.
private let dataEnvironmentVariable = "FIFTHEDITION_DATA"

/// Tests that decode the 5etools data itself, so that schema drift is caught.
///
/// These are skipped unless the `FIFTHEDITION_DATA` environment variable is set to the location of a 5etools source
/// checkout, so that a plain `swift test` stays fast and works offline.
@Suite(
    .enabled(
        if: ProcessInfo.processInfo.environment[dataEnvironmentVariable] != nil,
        "Set \(dataEnvironmentVariable) to a 5etools checkout",
    ),
)
struct DataTests {
    static let directory: URL? = ProcessInfo.processInfo.environment[dataEnvironmentVariable].map {
        URL(fileURLWithPath: $0, isDirectory: true)
    }

    /// Adventures in the data.
    ///
    /// Empty when the data is not available; the test that decodes the adventures fails in that case.
    static let adventures: [Adventure] = {
        guard let directory,
              let adventures = try? decode(Adventures.self, at: directory.appending(path: Adventures.location.path))
        else { return [] }
        return adventures.adventures
    }()

    /// Books in the data.
    ///
    /// Empty when the data is not available; the test that decodes the books fails in that case.
    static let books: [Book] = {
        guard let directory, let books = try? decode(Books.self, at: directory.appending(path: Books.location.path))
        else { return [] }
        return books.books
    }()

    /// Edition of each source in the data.
    static let editions = SourceEditions(books: Books(books), adventures: Adventures(adventures))

    static let bestiaryIndexURL: URL? = directory?.appending(path: Bestiary.location.path)

    /// Bestiary data files listed in the bestiary index, relative to the index.
    ///
    /// Empty when the data is not available; the bestiary index test fails in that case.
    static let bestiaryPaths: [String] = {
        guard let bestiaryIndexURL,
              let data = try? Data(contentsOf: bestiaryIndexURL),
              let index = try? JSONDecoder().decode(Index.self, from: data)
        else { return [] }
        return index.entries.values.sorted()
    }()

    static let spellIndexURL: URL? = directory?.appending(path: Spells.location.path)

    /// Spell data files listed in the spell index, relative to the index.
    ///
    /// Empty when the data is not available; the spell index test fails in that case.
    static let spellPaths: [String] = {
        guard let spellIndexURL,
              let data = try? Data(contentsOf: spellIndexURL),
              let index = try? JSONDecoder().decode(Index.self, from: data)
        else { return [] }
        return index.entries.values.sorted()
    }()

    static let classIndexURL: URL? = directory?.appending(path: Classes.location.path)

    /// Class data files listed in the class index, relative to the index.
    ///
    /// Empty when the data is not available; the class index test fails in that case.
    static let classPaths: [String] = {
        guard let classIndexURL,
              let data = try? Data(contentsOf: classIndexURL),
              let index = try? JSONDecoder().decode(Index.self, from: data)
        else { return [] }
        return index.entries.values.sorted()
    }()

    /// Containers that are decoded with the edition of each source.
    static let publishedContainers: [any PublishedContentContainer.Type] = [
        Actions.self,
        BaseItems.self,
        CharacterOptions.self,
        ConditionsAndDiseases.self,
        CreatureTemplates.self,
        EncounterTables.self,
        Languages.self,
        LootTables.self,
        NameTables.self,
        Objects.self,
        OptionalFeatures.self,
        Rules.self,
        Senses.self,
        Skills.self,
        Tables.self,
        TrapsAndHazards.self,
        Vehicles.self,
    ]

    /// Containers that hold copies, and need no templates to resolve them.
    static let copyableContainers: [any CopyableContentContainer.Type] = [
        Backgrounds.self,
        BastionFacilities.self,
        Classes.self,
        CultsAndBoons.self,
        Decks.self,
        Deities.self,
        Feats.self,
        Items.self,
        MagicVariants.self,
        Psionics.self,
        Recipes.self,
        Rewards.self,
        Spells.self,
        Taxonomy.self,
    ]

    /// Kinds of content that the schema has, but the data has none of.
    static let unusedEntities: Set<Entity> = [.diseaseFluff, .rewardFluff, .statusFluff]

    /// Creature keys present in the data that ``Creature`` is known not to handle yet.
    ///
    /// Remove a key from here when implementing it.
    static func decode<T: Decodable>(_ type: T.Type, at url: URL) throws -> T {
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(type, from: data)
    }

    static func decode<Container: PublishedContentContainer>(_ type: Container.Type, at url: URL) throws -> Container {
        try JSONDecoder().decode(type, from: Data(contentsOf: url), configuration: editions)
    }

    static func decode<Container: CopyableContentContainer>(_ type: Container.Type, at url: URL) throws -> Container {
        try JSONDecoder().decode(
            type,
            from: Data(contentsOf: url),
            configuration: Container.emptyConfiguration(editions: editions),
        )
    }

    /// Decodes the creature templates, which some containers with copies need.
    static func creatureTemplates() throws -> CreatureTemplates {
        try decode(CreatureTemplates.self, at: urls(at: CreatureTemplates.location)[0])
    }

    /// Decodes every bestiary, resolving copies.
    static func bestiaries() throws -> [URL: Bestiary] {
        let templates = try creatureTemplates().templates.map { ($0.uid, $0) }
        var configuration = Bestiary.emptyConfiguration(editions: editions)
        configuration.creatures.templates = Dictionary(templates, uniquingKeysWith: { first, _ in first })
        return try decodeResolvingCopies(Bestiary.self, configuration: configuration)
    }

    /// Decodes the legendary groups, resolving copies.
    static func legendaryGroups() throws -> [URL: LegendaryGroups] {
        let templates = try creatureTemplates().legendaryGroupTemplates.map { ($0.uid, $0) }
        return try decodeResolvingCopies(LegendaryGroups.self, configuration: CopyDecodingConfiguration(
            templates: Dictionary(templates, uniquingKeysWith: { first, _ in first }),
            editions: editions,
        ))
    }

    /// Checks the content of a container that was decoded from each of its data files.
    ///
    /// Every collection has to be found in the files, and all of its published content has to know its edition, and
    /// keep it when encoded.
    /// - Parameter containers: Container decoded from each file.
    static func checkCollections<Container: ContentContainer>(of containers: [URL: Container]) throws {
        let keys = try containers.keys.reduce(into: Set<String>()) { keys, url in
            let json = try JSONSerialization.jsonObject(with: Data(contentsOf: url))
            // Some files have a key for content, but none of it.
            try keys.formUnion(#require(json as? [String: Any]).filter { ($0.value as? [Any])?.isEmpty != true }.keys)
        }

        // The kind of each collection is the key that the data has it under.
        let missingEntities = Container.collections.map(\.entity).filter { !keys.contains($0.rawValue) }
        #expect(Set(missingEntities) == unusedEntities.intersection(Container.collections.map(\.entity)))

        // Fluff has the same keys whatever kind of content it is about.
        for collection in Container.collections where collection.entity.isFluff {
            for url in containers.keys {
                let unknownKeys = try Self.unknownKeys(
                    in: collection.entity.rawValue,
                    at: url,
                    for: Fluff<Creature>.CodingKeys.self,
                )
                #expect(unknownKeys == [], "\(url.lastPathComponent)")
            }
        }

        for collection in Container.collections where !unusedEntities.contains(collection.entity) {
            let contents = containers.values.flatMap { collection.content(of: $0) }
            #expect(!contents.isEmpty, "\(collection.entity)")

            // Every source in the data is known, but for the one that marks content that wasn't published in any.
            let published = contents.compactMap { $0 as? any EditionStoring }
            for content in published where content.source != "Generic" {
                #expect(content._edition != nil, "\(collection.entity) \(content.uid)")
            }

            // Encoding one of each kind is enough, because each has a single implementation.
            if let content = published.first {
                try checkEditionIsKept(by: content)
            }
        }
    }

    /// Checks that all of the content that says it has fluff finds some.
    /// - Parameters:
    ///   - contents: Content of every data file.
    ///   - fluff: Fluff of every data file, which may be about content that the content makes.
    static func checkFluff(of contents: [some FluffProviding], in fluff: [Fluff<some FluffProviding>]) {
        let identifiers = Set(fluff.map(\.identifier))
        #expect(identifiers.count == fluff.count)

        let describedContents = contents.filter { $0.hasFluff || $0.hasFluffImages }
        #expect(!describedContents.isEmpty)
        for content in describedContents {
            #expect(!identifiers.isDisjoint(with: content.fluffIdentifiers), "\(content.uid)")
        }
    }

    /// Checks that content keeps either edition when it is encoded.
    /// - Parameter content: Content to encode.
    static func checkEditionIsKept(by content: some PublishedContent) throws {
        for edition in Edition.allCases {
            var content = content
            content.edition = edition
            let decoded = try JSONDecoder().decode(type(of: content), from: JSONEncoder().encode(content))
            #expect(decoded.edition == edition, "\(content.uid)")
        }
    }

    /// Returns the URLs of the data files at the location.
    static func urls(at location: ContentLocation) throws -> [URL] {
        let directory = try #require(Self.directory)
        switch location {
        case let .indexed(indexPath, basePath):
            let index = try decode(Index.self, at: directory.appending(path: indexPath))
            return index.entries.values.map { directory.appending(path: basePath).appending(path: $0) }
        case let .shared(path):
            return [directory.appending(path: path)]
        }
    }

    /// Returns the URLs of the data files that hold the collections of a container.
    static func urls<Container: ContentContainer>(of _: Container.Type) throws -> [URL] {
        try Set(Container.collections.compactMap(\.location)).flatMap(urls(at:))
    }

    /// Decodes a container from each of its data files, resolving copies with the content of the others.
    ///
    /// Each file is decoded with the content of those decoded so far, and tried again after the rest when it needs
    /// more.
    static func decodeResolvingCopies<Container: CopyableContentContainer>(
        _: Container.Type,
        configuration: Container.DecodingConfiguration = Container.emptyConfiguration(editions: editions),
    ) throws -> [URL: Container] {
        var configuration = configuration
        var containers: [URL: Container] = [:]
        var pending = try urls(of: Container.self)
        while !pending.isEmpty {
            var unresolved: [URL] = []
            for url in pending {
                do {
                    let container = try JSONDecoder().decode(
                        Container.self,
                        from: Data(contentsOf: url),
                        configuration: configuration,
                    )
                    container.addParents(to: &configuration)
                    containers[url] = container
                } catch is UnresolvedCopiesError {
                    unresolved.append(url)
                }
            }
            try #require(unresolved.count < pending.count, "Copies in \(unresolved) are never resolved")
            pending = unresolved
        }
        return containers
    }

    /// Returns the keys used by objects in the array at `arrayKey` of the file, that have no case in the coding keys.
    ///
    /// Decoding ignores keys it doesn't know about, so this is what catches fields added to the data that the
    /// library silently drops. It only looks at the top-level keys of each object.
    static func unknownKeys<Key: CodingKey>(
        in arrayKey: String,
        at url: URL,
        for _: Key.Type,
        where isIncluded: ([String: Any]) -> Bool = { _ in true },
    ) throws -> Set<String> {
        let data = try Data(contentsOf: url)
        let json = try JSONSerialization.jsonObject(with: data)
        let root = try #require(json as? [String: Any])
        let objects = root[arrayKey] as? [[String: Any]] ?? []
        return Set(objects.filter(isIncluded).flatMap(\.keys)).filter { Key(stringValue: $0) == nil }
    }

    /// Returns every string value in the JSON file, at any depth.
    static func strings(at url: URL) throws -> [String] {
        func strings(in value: Any) -> [String] {
            switch value {
            case let string as String: [string]
            case let array as [Any]: array.flatMap(strings(in:))
            case let object as [String: Any]: object.values.flatMap(strings(in:))
            default: []
            }
        }

        let data = try Data(contentsOf: url)
        return try strings(in: JSONSerialization.jsonObject(with: data))
    }

    /// Returns the source identifiers of the books and adventures in the data.
    static func listedSources(in directory: URL) throws -> Set<String> {
        let books = try decode(Books.self, at: directory.appending(path: Books.location.path))
        let adventures = try decode(Adventures.self, at: directory.appending(path: Adventures.location.path))
        return Set(books.books.map(\.source) + adventures.adventures.map(\.source))
    }

    /// Returns the source identifiers of the content in every data file.
    ///
    /// Content is the objects in the top-level arrays of each file. Sources only mentioned inside content, such as
    /// where else it appears, are not included.
    static func contentSources(in directory: URL) throws -> Set<String> {
        let enumerator = try #require(FileManager.default.enumerator(
            at: directory.appending(path: "data"),
            includingPropertiesForKeys: nil,
        ))
        let urls = enumerator.compactMap { $0 as? URL }.filter { $0.pathExtension == "json" }
        return try urls.reduce(into: []) { sources, url in
            let json = try JSONSerialization.jsonObject(with: Data(contentsOf: url))
            let arrays = (json as? [String: Any] ?? [:]).values.compactMap { $0 as? [Any] }
            sources.formUnion(arrays.joined().compactMap { ($0 as? [String: Any])?["source"] as? String })
        }
    }

    @Test
    func `Decode renderer demo`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: "data/renderdemo.json")
        struct Demo: Decodable {
            var name: String
            var source: String
            var entry: Entry
        }

        let demo = try Self.decode([String: [Demo]].self, at: url)
        #expect(demo["renderdemo"]?.isEmpty == false)
    }

    @Test
    func `Parse markup in renderer demo`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: "data/renderdemo.json")
        let strings = try Self.strings(at: url)
        #expect(!strings.isEmpty)

        for string in strings {
            #expect(throws: Never.self, "\(string)") {
                try AttributedString(markup: string)
            }
        }
    }

    @Test(arguments: DataTests.publishedContainers)
    func `Every collection of published content is decoded`(container: any PublishedContentContainer.Type) throws {
        func check<Container: PublishedContentContainer>(_: Container.Type) throws {
            let urls = try Self.urls(of: Container.self)
            let containers = try urls.map { try ($0, Self.decode(Container.self, at: $0)) }
            try Self.checkCollections(of: Dictionary(uniqueKeysWithValues: containers))
        }

        try check(container)
    }

    @Test(arguments: DataTests.copyableContainers)
    func `Every collection of copyable content is decoded`(container: any CopyableContentContainer.Type) throws {
        func check<Container: CopyableContentContainer>(_: Container.Type) throws {
            let containers = try Self.decodeResolvingCopies(Container.self)
            #expect(try containers.count == Self.urls(of: Container.self).count)
            try Self.checkCollections(of: containers)
        }

        try check(container)
    }

    @Test
    func `Every collection of content that applies templates is decoded`() throws {
        try Self.checkCollections(of: Self.bestiaries())
        try Self.checkCollections(of: Self.legendaryGroups())
    }

    @Test
    func `Decode actions`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Actions.location.path)
        let actions = try Self.decode(Actions.self, at: url)
        #expect(!actions.actions.isEmpty)
    }

    @Test
    func `Every action in the Player's Handbook is known`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Actions.location.path)
        let actions = try Self.decode(Actions.self, at: url)
        let names = Set(actions.actions.filter { ["PHB", "XPHB"].contains($0.source) }.map(\.name))
        #expect(names.filter { Action(option: $0) == nil } == [])
    }

    @Test
    func `Action rules keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "action",
            at: directory.appending(path: Actions.location.path),
            for: Action.Rules.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode adventures`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Adventures.location.path)
        let adventures = try Self.decode(Adventures.self, at: url)
        #expect(!adventures.adventures.isEmpty)
    }

    @Test(arguments: DataTests.adventures)
    func `Decode text of adventure`(adventure: Adventure) throws {
        let directory = try #require(Self.directory)
        let adventures = try JSONDecoder().decode(
            Adventures.self,
            from: Data(contentsOf: directory.appending(path: Adventures.entriesPath(for: adventure))),
            configuration: [adventure],
        )
        #expect(adventures.adventures.map(\.id) == [adventure.id])
        #expect(adventures.adventures.first?.entries.count == adventure.contents.count)
    }

    @Test
    func `Adventure keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "adventure",
            at: directory.appending(path: Adventures.location.path),
            for: Adventure.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode backgrounds`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Backgrounds.location.path)
        let backgrounds = try Self.decode(Backgrounds.self, at: url)
        #expect(!backgrounds.backgrounds.isEmpty)
    }

    @Test
    func `Every background that has fluff finds it`() throws {
        let containers = try Self.decodeResolvingCopies(Backgrounds.self)
        Self.checkFluff(of: containers.values.flatMap(\.backgrounds), in: containers.values.flatMap(\.fluff))
    }

    @Test
    func `Background keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "background",
            at: directory.appending(path: Backgrounds.location.path),
            for: Background.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode books`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Books.location.path)
        let books = try Self.decode(Books.self, at: url)
        #expect(!books.books.isEmpty)
    }

    @Test(arguments: DataTests.books)
    func `Decode text of book`(book: Book) throws {
        let directory = try #require(Self.directory)
        let books = try JSONDecoder().decode(
            Books.self,
            from: Data(contentsOf: directory.appending(path: Books.entriesPath(for: book))),
            configuration: [book],
        )
        #expect(books.books.map(\.id) == [book.id])
        #expect(books.books.first?.entries.count == book.contents.count)
    }

    @Test
    func `Book keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "book",
            at: directory.appending(path: Books.location.path),
            for: Book.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode bestiary index`() throws {
        let bestiaryIndexURL = try #require(Self.bestiaryIndexURL)
        let index = try Self.decode(Index.self, at: bestiaryIndexURL)
        #expect(!index.entries.isEmpty)
        #expect(Self.bestiaryPaths.count == index.entries.count)
    }

    @Test
    func `Resolve copies in every bestiary`() throws {
        let bestiaries = try Self.bestiaries()
        #expect(try bestiaries.count == Self.urls(of: Bestiary.self).count)

        // Creatures don't state an edition, so each has that of its source.
        for creature in bestiaries.values.flatMap(\.creatures) {
            #expect(creature._edition == Self.editions[creature.source], "\(creature.uid)")
        }

        // Every creature is resolved, none left out, and followed by its versions, each with an identity of its own.
        for (url, bestiary) in bestiaries {
            let json = try #require(JSONSerialization.jsonObject(with: Data(contentsOf: url)) as? [String: Any])
            let objects = json["monster"] as? [[String: Any]] ?? []
            let versionCount = objects.reduce(0) { count, object in
                let versions = object["_versions"] as? [[String: Any]] ?? []
                let variants = object["variant"] as? [[String: Any]] ?? []
                return versions.reduce(count) { $0 + (($1["_implementations"] as? [Any])?.count ?? 1) }
                    + variants.count { $0["_version"] != nil }
            }
            #expect(bestiary.creatures.count == objects.count + versionCount, "\(url.lastPathComponent)")
            #expect(Set(bestiary.creatures.map(\.uid)).count == bestiary.creatures.count, "\(url.lastPathComponent)")
        }

        Self.checkFluff(of: bestiaries.values.flatMap(\.creatures), in: bestiaries.values.flatMap(\.fluff))
    }

    @Test(arguments: DataTests.bestiaryPaths)
    func `Creature keys are all known`(path: String) throws {
        let bestiaryIndexURL = try #require(Self.bestiaryIndexURL)
        let url = bestiaryIndexURL.deletingLastPathComponent().appending(path: path)
        let unknownKeys = try Self.unknownKeys(in: "monster", at: url, for: Creature.CodingKeys.self)
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode creature templates`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: CreatureTemplates.location.path)
        let templates = try Self.decode(CreatureTemplates.self, at: url)
        #expect(!templates.templates.isEmpty)
        #expect(!templates.legendaryGroupTemplates.isEmpty)
    }

    @Test
    func `Encode creature templates`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: CreatureTemplates.location.path)
        let templates = try Self.decode(CreatureTemplates.self, at: url)
        let data = try JSONEncoder().encode(templates)
        #expect(try JSONDecoder().decode(CreatureTemplates.self, from: data, configuration: [:]) == templates)
    }

    @Test
    func `Creature template keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "monsterTemplate",
            at: directory.appending(path: CreatureTemplates.location.path),
            for: CreatureTemplate.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode class index`() throws {
        let classIndexURL = try #require(Self.classIndexURL)
        let index = try Self.decode(Index.self, at: classIndexURL)
        #expect(!index.entries.isEmpty)
        #expect(Self.classPaths.count == index.entries.count)
    }

    @Test
    func `Resolve copies in every class file`() throws {
        let containers = try Self.decodeResolvingCopies(Classes.self)
        #expect(try containers.count == Self.urls(of: Classes.self).count)

        // Everything is resolved, none left out.
        for (url, classes) in containers {
            let json = try #require(JSONSerialization.jsonObject(with: Data(contentsOf: url)) as? [String: Any])
            #expect(classes.classes.count == (json["class"] as? [Any])?.count ?? 0, "\(url.lastPathComponent)")
            #expect(classes.subclasses.count == (json["subclass"] as? [Any])?.count ?? 0, "\(url.lastPathComponent)")
        }

        // Each has an identifier of its own.
        let classes = containers.values.flatMap(\.classes)
        let subclasses = containers.values.flatMap(\.subclasses)
        let classFeatures = containers.values.flatMap(\.classFeatures)
        let subclassFeatures = containers.values.flatMap(\.subclassFeatures)
        let classUIDs = Set(classes.map(\.uid))
        let classFeatureIdentifiers = Set(classFeatures.map(\.identifier))
        let subclassFeatureIdentifiers = Set(subclassFeatures.map(\.identifier))
        #expect(classUIDs.count == classes.count)
        #expect(Set(subclasses.map(\.identifier)).count == subclasses.count)
        #expect(classFeatureIdentifiers.count == classFeatures.count)
        #expect(subclassFeatureIdentifiers.count == subclassFeatures.count)

        Self.checkFluff(of: classes, in: containers.values.flatMap(\.classFluff))
        Self.checkFluff(of: subclasses, in: containers.values.flatMap(\.subclassFluff))

        // Many modern subclasses use the fluff of the legacy ones.
        #expect(subclasses
            .contains { $0.name == "College of Swords" && $0.characterClass.source == "XPHB" && $0.hasFluffImages })

        // Every class and subclass gives features that exist, and every subclass is of a class that does.
        for characterClass in classes {
            #expect(
                classFeatureIdentifiers.isSuperset(of: characterClass.features.map(\.identifier)),
                "\(characterClass.name)",
            )
        }
        for subclass in subclasses {
            #expect(classUIDs.contains(subclass.characterClass), "\(subclass.name)")
            #expect(subclassFeatureIdentifiers.isSuperset(of: subclass.features), "\(subclass.name)")
        }
    }

    @Test(arguments: DataTests.classPaths)
    func `Class keys are all known`(path: String) throws {
        let classIndexURL = try #require(Self.classIndexURL)
        let url = classIndexURL.deletingLastPathComponent().appending(path: path)
        #expect(try Self.unknownKeys(in: "class", at: url, for: CharacterClass.CodingKeys.self) == [])
        #expect(try Self.unknownKeys(in: "classFeature", at: url, for: ClassFeature.CodingKeys.self) == [])
        #expect(try Self.unknownKeys(in: "subclassFeature", at: url, for: SubclassFeature.CodingKeys.self) == [])

        // Some subclasses hold their own fluff, which the container decodes.
        #expect(try Self.unknownKeys(in: "subclass", at: url, for: Subclass.CodingKeys.self)
            .subtracting(["fluff"]) == [])
    }

    @Test
    func `Decode cults and boons`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: CultsAndBoons.location.path)
        let cultsAndBoons = try Self.decode(CultsAndBoons.self, at: url)
        #expect(!cultsAndBoons.cults.isEmpty)
        #expect(!cultsAndBoons.boons.isEmpty)
    }

    @Test
    func `Cult keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "cult",
            at: directory.appending(path: CultsAndBoons.location.path),
            for: Cult.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Boon keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "boon",
            at: directory.appending(path: CultsAndBoons.location.path),
            for: Boon.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode decks`() throws {
        let directory = try #require(Self.directory)
        let decks = try JSONDecoder().decode(
            Decks.self,
            from: Data(contentsOf: directory.appending(path: Decks.location.path)),
            configuration: Decks.emptyConfiguration(editions: Self.editions),
        )
        #expect(!decks.decks.isEmpty)
        #expect(decks.decks.contains { $0.copyOf != nil })

        // Every card has an identifier of its own, and every deck and spread uses those of cards that exist.
        let identifiers = Set(decks.cards.map(\.identifier))
        #expect(!identifiers.isEmpty)
        #expect(identifiers.count == decks.cards.count)
        for deck in decks.decks {
            #expect(identifiers.isSuperset(of: deck.cards.map(\.identifier)), "\(deck.name)")

            let outcomes = deck.spreads.flatMap { [$0.outcomes] + $0.positions.map(\.outcomes) }
            let maps = outcomes.flatMap { Array($0.adventures.values) + Array($0.books.values) }
            #expect(identifiers.isSuperset(of: maps.flatMap(\.keys)), "\(deck.name)")
        }
    }

    @Test
    func `Deck keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "deck",
            at: directory.appending(path: Decks.location.path),
            for: Deck.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Card keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "card",
            at: directory.appending(path: Decks.location.path),
            for: Card.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode deities`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Deities.location.path)
        let deities = try JSONDecoder().decode(
            Deities.self,
            from: Data(contentsOf: url),
            configuration: CopyDecodingConfiguration(editions: Self.editions),
        ).deities
        #expect(!deities.isEmpty)
        #expect(Set(deities.map(\.identifier)).count == deities.count)

        // Every copy is of the deity that it adds to.
        let copies = deities.filter { $0.copyOf != nil }
        #expect(!copies.isEmpty)
        #expect(copies.allSatisfy { $0.copyOf == $0.extensionOf })
    }

    @Test
    func `Deity keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "deity",
            at: directory.appending(path: Deities.location.path),
            for: Deity.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode encounter tables`() throws {
        let directory = try #require(Self.directory)
        let groups = try Self.decode(EncounterTables.self, at: directory.appending(path: EncounterTables.location.path))
            .groups
        #expect(!groups.isEmpty)

        // Every table has a row for each roll, up to the highest result of its dice.
        for group in groups {
            for table in group.tables {
                let range = try #require(table.dice?.range)
                #expect(table.rows.flatMap { Array($0.rolls) } == Array(range), "\(group.name)")
            }
        }
    }

    @Test
    func `Encounter table group keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "encounter",
            at: directory.appending(path: EncounterTables.location.path),
            for: EncounterTableGroup.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode legendary groups`() throws {
        let legendaryGroups = try Self.legendaryGroups().values.flatMap(\.legendaryGroups)
        #expect(!legendaryGroups.isEmpty)
        // Every version that a legendary group writes follows it.
        #expect(legendaryGroups.compactMap(\.versionOf).count
            == legendaryGroups.map(\.versions.count).reduce(0, +))
        #expect(legendaryGroups.contains { $0.versionOf != nil })
    }

    @Test
    func `Legendary group keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "legendaryGroup",
            at: directory.appending(path: LegendaryGroups.location.path),
            for: LegendaryGroup.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode loot tables`() throws {
        let directory = try #require(Self.directory)
        let loot = try Self.decode(LootTables.self, at: directory.appending(path: LootTables.location.path))
        #expect(!loot.individualTreasures.isEmpty)
        #expect(!loot.hoards.isEmpty)
        #expect(!loot.dragonHoards.isEmpty)

        // Every table has a row for each roll of a d100.
        let tables = loot.individualTreasures.map { $0.rows.map(\.rolls) }
            + loot.hoards.map { $0.rows.map(\.rolls) }
            + loot.magicItems.map { $0.rows.map(\.rolls) }
            + [loot.dragonMundaneItems.map(\.rolls)]
        for rolls in tables {
            #expect(rolls.flatMap { Array($0) } == Array(1...100))
        }
    }

    @Test
    func `Hoards refer to tables that exist`() throws {
        let directory = try #require(Self.directory)
        let loot = try Self.decode(LootTables.self, at: directory.appending(path: LootTables.location.path))
        let gemstones = Set(loot.gemstones.map(\.value))
        let artObjects = Set(loot.artObjects.map(\.value))
        let magicItems = Set(loot.magicItems.map(\.type))

        func values(of valuables: HoardValuables?) -> [Int] {
            switch valuables?.value {
            case let .fixed(value): [value]
            case let .rolled(rows): rows.map(\.value)
            case nil: []
            }
        }

        func types(of items: HoardMagicItems) -> [MagicItemTable.TableType] {
            switch items.table {
            case .characterLevel: []
            case let .fixed(type): [type]
            case let .rolled(rows): rows.map(\.type)
            }
        }

        let rows = loot.hoards.flatMap(\.rows)
        let dragonHoards = loot.dragonHoards
        #expect(gemstones.isSuperset(of: rows.flatMap { values(of: $0.gemstones) }))
        #expect(gemstones.isSuperset(of: dragonHoards.flatMap { values(of: $0.gemstones) }))
        #expect(artObjects.isSuperset(of: rows.flatMap { values(of: $0.artObjects) }))
        #expect(artObjects.isSuperset(of: dragonHoards.flatMap { values(of: $0.artObjects) }))
        #expect(magicItems.isSuperset(of: rows.flatMap(\.magicItems).flatMap(types(of:))))
        #expect(magicItems.isSuperset(of: dragonHoards.flatMap(\.magicItems).flatMap(types(of:))))
    }

    @Test
    func `Loot table keys are all known`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: LootTables.location.path)
        #expect(try Self.unknownKeys(in: "individual", at: url, for: IndividualTreasure.CodingKeys.self) == [])
        #expect(try Self.unknownKeys(in: "hoard", at: url, for: TreasureHoard.CodingKeys.self) == [])
        #expect(try Self.unknownKeys(in: "gems", at: url, for: ValuablesTable.CodingKeys.self) == [])
        #expect(try Self.unknownKeys(in: "artObjects", at: url, for: ValuablesTable.CodingKeys.self) == [])
        #expect(try Self.unknownKeys(in: "magicItems", at: url, for: MagicItemTable.CodingKeys.self) == [])
        #expect(try Self.unknownKeys(in: "dragonMundaneItems", at: url, for: LootItem.CodingKeys.self) == [])
        #expect(try Self.unknownKeys(in: "dragon", at: url, for: DragonHoard.CodingKeys.self) == [])
    }

    @Test
    func `Decode skills`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Skills.location.path)
        let skills = try Self.decode(Skills.self, at: url)
        #expect(!skills.skills.isEmpty)
    }

    @Test
    func `Skill rules keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "skill",
            at: directory.appending(path: Skills.location.path),
            for: Skill.Rules.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode conditions and diseases`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: ConditionsAndDiseases.location.path)
        let conditionsAndDiseases = try Self.decode(ConditionsAndDiseases.self, at: url)
        #expect(!conditionsAndDiseases.conditions.isEmpty)
        #expect(!conditionsAndDiseases.diseases.isEmpty)
        #expect(!conditionsAndDiseases.statuses.isEmpty)
    }

    @Test
    func `Every condition that has fluff finds it`() throws {
        let containers = try Self.urls(of: ConditionsAndDiseases.self).map {
            try Self.decode(ConditionsAndDiseases.self, at: $0)
        }
        Self.checkFluff(of: containers.flatMap(\.conditions), in: containers.flatMap(\.conditionFluff))
    }

    @Test
    func `Condition, disease, and status keys are all known`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: ConditionsAndDiseases.location.path)
        #expect(try Self.unknownKeys(in: "condition", at: url, for: Condition.Rules.CodingKeys.self) == [])
        #expect(try Self.unknownKeys(in: "disease", at: url, for: Disease.Rules.CodingKeys.self) == [])
        #expect(try Self.unknownKeys(in: "status", at: url, for: Status.Rules.CodingKeys.self) == [])
    }

    @Test
    func `Decode items`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Items.location.path)
        let items = try JSONDecoder().decode(
            Items.self,
            from: Data(contentsOf: url),
            configuration: Items.DecodingConfiguration(editions: Self.editions),
        )
        #expect(!items.items.isEmpty)
        #expect(!items.groups.isEmpty)
    }

    @Test
    func `Every item that has fluff finds it`() throws {
        let containers = try Self.decodeResolvingCopies(Items.self)
        let fluff = containers.values.flatMap(\.fluff)
        Self.checkFluff(of: containers.values.flatMap { $0.items + $0.groups }, in: fluff)

        let baseItems = try Self.urls(of: BaseItems.self).map { try Self.decode(BaseItems.self, at: $0) }
        Self.checkFluff(of: baseItems.flatMap(\.items), in: fluff)

        let magicVariants = try Self.decodeResolvingCopies(MagicVariants.self)
        Self.checkFluff(of: magicVariants.values.flatMap(\.variants), in: fluff)
    }

    @Test
    func `Shared item text is all known`() throws {
        let directory = try #require(Self.directory)
        let baseItems = try Self.decode(BaseItems.self, at: directory.appending(path: BaseItems.location.path))
        let items = try Self.decode(Items.self, at: directory.appending(path: Items.location.path))
        for item in items.items + items.groups {
            let entries = item.printedEntries(using: baseItems)
            #expect(!entries.contains { entry in
                guard case let .string(string) = entry else { return false }
                return string.hasPrefix("{#itemEntry")
            }, "\(item.uid.string)")
        }
    }

    @Test
    func `Item keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "item",
            at: directory.appending(path: Items.location.path),
            for: Item.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Item group keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "itemGroup",
            at: directory.appending(path: Items.location.path),
            for: Item.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode base items`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: BaseItems.location.path)
        let baseItems = try Self.decode(BaseItems.self, at: url)
        #expect(!baseItems.items.isEmpty)
        #expect(!baseItems.properties.isEmpty)
        #expect(!baseItems.types.isEmpty)
        #expect(!baseItems.typeAdditions.isEmpty)
        #expect(!baseItems.entries.isEmpty)
        #expect(!baseItems.masteries.isEmpty)
    }

    @Test
    func `Base item keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "baseitem",
            at: directory.appending(path: BaseItems.location.path),
            for: Item.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Item property keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "itemProperty",
            at: directory.appending(path: BaseItems.location.path),
            for: ItemProperty.Rules.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Item type keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "itemType",
            at: directory.appending(path: BaseItems.location.path),
            for: ItemType.Rules.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Item type addition keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "itemTypeAdditionalEntries",
            at: directory.appending(path: BaseItems.location.path),
            for: ItemType.AdditionalRules.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Shared item text keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "itemEntry",
            at: directory.appending(path: BaseItems.location.path),
            for: ItemEntry.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Item mastery keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "itemMastery",
            at: directory.appending(path: BaseItems.location.path),
            for: ItemMastery.Rules.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode magic variants`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: MagicVariants.location.path)
        let magicVariants = try JSONDecoder().decode(
            MagicVariants.self,
            from: Data(contentsOf: url),
            configuration: CopyDecodingConfiguration(editions: Self.editions),
        )
        #expect(!magicVariants.variants.isEmpty)
    }

    @Test
    func `Magic variants apply to base items`() throws {
        let directory = try #require(Self.directory)
        let baseItems = try Self.decode(BaseItems.self, at: directory.appending(path: BaseItems.location.path))
        let magicVariants = try Self.decode(
            MagicVariants.self,
            at: directory.appending(path: MagicVariants.location.path),
        )
        let unusedVariants = magicVariants.variants.filter { variant in
            !baseItems.items.contains { variant.applies(to: $0) }
        }

        // These need an item that is only in the legacy edition, but aren't marked as legacy magic themselves.
        #expect(Set(unusedVariants.map(\.uid)) == [
            "+1 Weapon (no damage)|DMG",
            "+2 Weapon (no damage)|DMG",
            "+3 Weapon (no damage)|DMG",
            "Molten Bronze Skin|MOT",
        ])
    }

    @Test
    func `Magic variant values are all filled in`() throws {
        let directory = try #require(Self.directory)
        let baseItems = try Self.decode(BaseItems.self, at: directory.appending(path: BaseItems.location.path))
        let magicVariants = try Self.decode(
            MagicVariants.self,
            at: directory.appending(path: MagicVariants.location.path),
        )
        for variant in magicVariants.variants {
            // Every item gets the same text, so one of them is enough.
            guard let item = baseItems.items.lazy.compactMap({ variant.item(from: $0) }).first else { continue }

            let entries = try JSONEncoder().encode(item.printedEntries(using: baseItems))
            #expect(!String(decoding: entries, as: UTF8.self).contains("{="), "\(item.uid.string)")
        }
    }

    @Test
    func `Magic variant keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "magicvariant",
            at: directory.appending(path: MagicVariants.location.path),
            for: MagicVariant.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode name tables`() throws {
        let directory = try #require(Self.directory)
        let groups = try Self.decode(NameTables.self, at: directory.appending(path: NameTables.location.path)).groups
        #expect(!groups.isEmpty)

        // Every table has a row for each roll, up to the highest result of its dice.
        for group in groups {
            for table in group.tables {
                let range = try #require(table.dice?.range)
                #expect(table.rows.flatMap { Array($0.rolls) } == Array(range), "\(group.name)")
            }
        }
    }

    @Test
    func `Name table group keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "name",
            at: directory.appending(path: NameTables.location.path),
            for: NameTableGroup.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode senses`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Senses.location.path)
        let senses = try Self.decode(Senses.self, at: url)
        #expect(!senses.senses.isEmpty)
    }

    @Test
    func `Sense rules keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "sense",
            at: directory.appending(path: Senses.location.path),
            for: Sense.Rules.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode objects`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Objects.location.path)
        let objects = try Self.decode(Objects.self, at: url)
        #expect(!objects.objects.isEmpty)
    }

    @Test
    func `Every object that has fluff finds it`() throws {
        let containers = try Self.urls(of: Objects.self).map { try Self.decode(Objects.self, at: $0) }
        Self.checkFluff(of: containers.flatMap(\.objects), in: containers.flatMap(\.fluff))
    }

    @Test
    func `Object keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "object",
            at: directory.appending(path: Objects.location.path),
            for: Object.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode rules`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Rules.location.path)
        let rules = try Self.decode(Rules.self, at: url)
        #expect(!rules.rules.isEmpty)
    }

    @Test
    func `Rule keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "variantrule",
            at: directory.appending(path: Rules.location.path),
            for: Rule.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode species`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Taxonomy.location.path)
        let taxonomy = try JSONDecoder().decode(
            Taxonomy.self,
            from: Data(contentsOf: url),
            configuration: Taxonomy.DecodingConfiguration(editions: Self.editions),
        )
        #expect(!taxonomy.species.isEmpty)
        // Every version that a species or subspecies writes is there.
        let versions = taxonomy.species.flatMap(\.versions) + taxonomy.subspecies.flatMap(\.versions)
        #expect(taxonomy.species.compactMap(\.versionOf).count == versions.count)
        #expect(taxonomy.species.contains { $0.versionOf != nil })
        #expect(!taxonomy.subspecies.isEmpty)
    }

    @Test
    func `Species keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "race",
            at: directory.appending(path: Taxonomy.location.path),
            for: Species.CodingKeys.self,
        )
        // Sounds aren't decoded.
        #expect(unknownKeys == ["soundClip"])
    }

    @Test
    func `Every species and subspecies that has fluff finds it`() throws {
        let containers = try Self.decodeResolvingCopies(Taxonomy.self)
        let fluff = containers.values.flatMap(\.fluff)
        Self.checkFluff(of: containers.values.flatMap(\.species), in: fluff)
        Self.checkFluff(of: containers.values.flatMap(\.subspecies), in: fluff)
    }

    @Test
    func `Subspecies keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "subrace",
            at: directory.appending(path: Taxonomy.location.path),
            for: Subspecies.CodingKeys.self,
        )
        // Sounds aren't decoded.
        #expect(unknownKeys == ["soundClip"])
    }

    @Test
    func `Decode languages`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Languages.location.path)
        let languages = try Self.decode(Languages.self, at: url)
        #expect(!languages.languages.isEmpty)
        #expect(!languages.scripts.isEmpty)
    }

    @Test
    func `Every language that has fluff finds it`() throws {
        let containers = try Self.urls(of: Languages.self).map { try Self.decode(Languages.self, at: $0) }
        Self.checkFluff(of: containers.flatMap(\.languages), in: containers.flatMap(\.fluff))
    }

    @Test
    func `Language rules and script keys are all known`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Languages.location.path)
        #expect(try Self.unknownKeys(in: "language", at: url, for: Language.Rules.CodingKeys.self) == [])
        #expect(try Self.unknownKeys(in: "languageScript", at: url, for: Script.Rules.CodingKeys.self) == [])
    }

    @Test
    func `Decode traps and hazards`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: TrapsAndHazards.location.path)
        let trapsAndHazards = try Self.decode(TrapsAndHazards.self, at: url)
        #expect(!trapsAndHazards.traps.isEmpty)
        #expect(!trapsAndHazards.hazards.isEmpty)
    }

    @Test
    func `Every trap and hazard that has fluff finds it`() throws {
        let containers = try Self.urls(of: TrapsAndHazards.self).map { try Self.decode(TrapsAndHazards.self, at: $0) }
        Self.checkFluff(of: containers.flatMap(\.traps), in: containers.flatMap(\.trapFluff))
        Self.checkFluff(of: containers.flatMap(\.hazards), in: containers.flatMap(\.hazardFluff))
    }

    @Test
    func `Trap keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "trap",
            at: directory.appending(path: TrapsAndHazards.location.path),
            for: Trap.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Hazard keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "hazard",
            at: directory.appending(path: TrapsAndHazards.location.path),
            for: Hazard.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode tables`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Tables.location.path)
        let tables = try Self.decode(Tables.self, at: url)
        #expect(!tables.tables.isEmpty)
    }

    @Test
    func `Table keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "table",
            at: directory.appending(path: Tables.location.path),
            for: Table.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode optional features`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: OptionalFeatures.location.path)
        let optionalFeatures = try Self.decode(OptionalFeatures.self, at: url)
        #expect(!optionalFeatures.optionalFeatures.isEmpty)
    }

    @Test
    func `Every optional feature that has fluff finds it`() throws {
        let containers = try Self.urls(of: OptionalFeatures.self).map { try Self.decode(OptionalFeatures.self, at: $0) }
        Self.checkFluff(of: containers.flatMap(\.optionalFeatures), in: containers.flatMap(\.fluff))
    }

    @Test
    func `Optional feature keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "optionalfeature",
            at: directory.appending(path: OptionalFeatures.location.path),
            for: OptionalFeature.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode psionics`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Psionics.location.path)
        let psionics = try Self.decode(Psionics.self, at: url)
        #expect(!psionics.psionics.isEmpty)
    }

    @Test
    func `Psionic keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "psionic",
            at: directory.appending(path: Psionics.location.path),
            for: Psionic.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode recipes`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Recipes.location.path)
        let recipes = try Self.decode(Recipes.self, at: url)
        #expect(!recipes.recipes.isEmpty)
    }

    @Test
    func `Every recipe that has fluff finds it`() throws {
        let containers = try Self.decodeResolvingCopies(Recipes.self)
        Self.checkFluff(of: containers.values.flatMap(\.recipes), in: containers.values.flatMap(\.fluff))
    }

    @Test
    func `Recipe keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "recipe",
            at: directory.appending(path: Recipes.location.path),
            for: Recipe.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode rewards`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Rewards.location.path)
        let rewards = try Self.decode(Rewards.self, at: url)
        #expect(!rewards.rewards.isEmpty)
    }

    @Test
    func `Reward keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "reward",
            at: directory.appending(path: Rewards.location.path),
            for: Reward.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode bastion facilities`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: BastionFacilities.location.path)
        let facilities = try Self.decode(BastionFacilities.self, at: url)
        #expect(!facilities.facilities.isEmpty)
    }

    @Test
    func `Every bastion facility that has fluff finds it`() throws {
        let containers = try Self.decodeResolvingCopies(BastionFacilities.self)
        Self.checkFluff(of: containers.values.flatMap(\.facilities), in: containers.values.flatMap(\.fluff))
    }

    @Test
    func `Bastion facility keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "facility",
            at: directory.appending(path: BastionFacilities.location.path),
            for: BastionFacility.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode character options`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: CharacterOptions.location.path)
        let characterOptions = try Self.decode(CharacterOptions.self, at: url)
        #expect(!characterOptions.characterOptions.isEmpty)
    }

    @Test
    func `Every character option that has fluff finds it`() throws {
        let containers = try Self.urls(of: CharacterOptions.self).map { try Self.decode(CharacterOptions.self, at: $0) }
        Self.checkFluff(of: containers.flatMap(\.characterOptions), in: containers.flatMap(\.fluff))
    }

    @Test
    func `Character option keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "charoption",
            at: directory.appending(path: CharacterOptions.location.path),
            for: CharacterOption.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode spell index`() throws {
        let spellIndexURL = try #require(Self.spellIndexURL)
        let index = try Self.decode(Index.self, at: spellIndexURL)
        #expect(!index.entries.isEmpty)
        #expect(Self.spellPaths.count == index.entries.count)
    }

    @Test(arguments: DataTests.spellPaths)
    func `Decode spells`(path: String) throws {
        let spellIndexURL = try #require(Self.spellIndexURL)
        let url = spellIndexURL.deletingLastPathComponent().appending(path: path)
        let spells = try Self.decode(Spells.self, at: url)
        #expect(!spells.spells.isEmpty)
    }

    @Test(arguments: DataTests.spellPaths)
    func `Spell keys are all known`(path: String) throws {
        let spellIndexURL = try #require(Self.spellIndexURL)
        let url = spellIndexURL.deletingLastPathComponent().appending(path: path)
        let unknownKeys = try Self.unknownKeys(in: "spell", at: url, for: Spell.CodingKeys.self)
        #expect(unknownKeys == [])
    }

    @Test
    func `Every spell that has fluff finds it`() throws {
        let containers = try Self.decodeResolvingCopies(Spells.self)
        Self.checkFluff(of: containers.values.flatMap(\.spells), in: containers.values.flatMap(\.fluff))
    }

    @Test
    func `Decode spell sources`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: SpellSources.location.path)
        let sources = try Self.decode(SpellSources.self, at: url)
        #expect(!sources.spells.isEmpty)
    }

    @Test
    func `Decode feats`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Feats.location.path)
        let feats = try Self.decode(Feats.self, at: url)
        #expect(!feats.feats.isEmpty)
        // Every version that a feat writes follows it.
        #expect(feats.feats.compactMap(\.versionOf).count == feats.feats.map(\.versions.count).reduce(0, +))
        #expect(feats.feats.contains { $0.versionOf != nil })
    }

    @Test
    func `Every feat that has fluff finds it`() throws {
        let containers = try Self.decodeResolvingCopies(Feats.self)
        Self.checkFluff(of: containers.values.flatMap(\.feats), in: containers.values.flatMap(\.fluff))
    }

    @Test
    func `Feat keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "feat",
            at: directory.appending(path: Feats.location.path),
            for: Feat.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Every source of content has a name`() throws {
        let directory = try #require(Self.directory)
        let sources = try Self.contentSources(in: directory)
        #expect(!sources.isEmpty)

        let unlisted = UnlistedSources().unlistedSource.map(\.source)
        // Generic marks the renderer demo and the shapes of encounters, which weren't published in any source.
        let named = try Self.listedSources(in: directory).union(unlisted).union(["Generic"])
        #expect(sources.subtracting(named) == [])
    }

    @Test
    func `Unlisted sources are not books or adventures`() throws {
        let directory = try #require(Self.directory)
        let listed = try Self.listedSources(in: directory)
        let unlisted = UnlistedSources().unlistedSource.map(\.source)
        #expect(listed.intersection(unlisted) == [])
    }

    @Test
    func `Decode vehicles`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Vehicles.location.path)
        let vehicles = try Self.decode(Vehicles.self, at: url)
        #expect(!vehicles.vehicles.isEmpty)
        #expect(!vehicles.upgrades.isEmpty)
    }

    @Test
    func `Every vehicle that has fluff finds it`() throws {
        let containers = try Self.urls(of: Vehicles.self).map { try Self.decode(Vehicles.self, at: $0) }
        Self.checkFluff(of: containers.flatMap(\.vehicles), in: containers.flatMap(\.fluff))
    }

    @Test
    func `Vehicle keys are all known`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Vehicles.location.path)

        // Each kind of vehicle has the keys of the type that describes it, besides those of any vehicle.
        func unknownKeys(of type: String, for key: (some CodingKey).Type) throws -> Set<String> {
            try Self.unknownKeys(in: "vehicle", at: url, for: key) { $0["vehicleType"] as? String == type }
                .filter { Vehicle.CodingKeys(stringValue: $0) == nil }
        }
        #expect(try unknownKeys(of: "CREATURE", for: Creature.CodingKeys.self) == [])
        #expect(try unknownKeys(of: "ELEMENTAL_AIRSHIP", for: Vehicle.ElementalAirship.CodingKeys.self) == [])
        #expect(try unknownKeys(of: "INFWAR", for: Vehicle.InfernalWarMachine.CodingKeys.self) == [])
        #expect(try unknownKeys(of: "OBJECT", for: Object.CodingKeys.self) == [])
        #expect(try unknownKeys(of: "SHIP", for: Vehicle.Ship.CodingKeys.self) == [])
        #expect(try unknownKeys(of: "SPELLJAMMER", for: Vehicle.Spelljammer.CodingKeys.self) == [])
    }

    @Test
    func `Vehicle upgrade keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "vehicleUpgrade",
            at: directory.appending(path: Vehicles.location.path),
            for: VehicleUpgrade.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }
}
