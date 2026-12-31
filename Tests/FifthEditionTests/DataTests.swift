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
              let adventures = try? decode(Adventures.self, at: directory.appending(path: Adventures.jsonPath))
        else { return [] }
        return adventures.adventures
    }()

    /// Books in the data.
    ///
    /// Empty when the data is not available; the test that decodes the books fails in that case.
    static let books: [Book] = {
        guard let directory, let books = try? decode(Books.self, at: directory.appending(path: Books.jsonPath))
        else { return [] }
        return books.books
    }()

    /// Edition of each source in the data.
    static let editions = SourceEditions(books: Books(books), adventures: Adventures(adventures))

    static let bestiaryIndexURL: URL? = directory?.appending(path: Bestiary.jsonIndexPath)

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

    static let spellIndexURL: URL? = directory?.appending(path: Spells.jsonIndexPath)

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

    static let classIndexURL: URL? = directory?.appending(path: Classes.jsonIndexPath)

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

    /// Container of content that can be decoded from its data files.
    ///
    /// The `@Test` macro can't expand a parameter with the type `any (ContentContainer & Decodable).Type`.
    typealias DecodableContainer = ContentContainer & Decodable

    /// Containers that are found at a location in the data.
    static let containers: [any DecodableContainer.Type] = [
        Actions.self,
        Adventures.self,
        Backgrounds.self,
        BaseItems.self,
        BastionFacilities.self,
        Bestiary.self,
        Books.self,
        CharacterOptions.self,
        Classes.self,
        ConditionsAndDiseases.self,
        CreatureTemplates.self,
        CultsAndBoons.self,
        Decks.self,
        Deities.self,
        EncounterTables.self,
        Feats.self,
        Items.self,
        Languages.self,
        LegendaryGroups.self,
        LootTables.self,
        MagicVariants.self,
        NameTables.self,
        Objects.self,
        OptionalFeatures.self,
        Psionics.self,
        Recipes.self,
        Rewards.self,
        Rules.self,
        Senses.self,
        Skills.self,
        Spells.self,
        Tables.self,
        Taxonomy.self,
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

    /// Creature keys present in the data that ``Creature`` is known not to handle yet.
    ///
    /// Remove a key from here when implementing it.
    static func decode<T: Decodable>(_ type: T.Type, at url: URL) throws -> T {
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(type, from: data)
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
        var pending = try urls(at: Container.location)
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
        let books = try decode(Books.self, at: directory.appending(path: Books.jsonPath))
        let adventures = try decode(Adventures.self, at: directory.appending(path: Adventures.jsonPath))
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

    @Test(arguments: DataTests.containers)
    func `Every collection is found at the location of its container`(
        container: any DecodableContainer.Type,
    ) throws {
        func check<Container: DecodableContainer>(_: Container.Type) throws {
            let urls = try Self.urls(at: Container.location)
            let containers = try urls.map { try Self.decode(Container.self, at: $0) }
            let keys = try urls.reduce(into: Set<String>()) { keys, url in
                let json = try JSONSerialization.jsonObject(with: Data(contentsOf: url))
                try keys.formUnion(#require(json as? [String: Any]).keys)
            }

            // The kind of each collection is the key that the data has it under.
            #expect(Set(Container.collections.map(\.entity.rawValue)).subtracting(keys) == [])
            for collection in Container.collections {
                #expect(containers.contains { !collection.content(of: $0).isEmpty }, "\(collection.entity)")
            }
        }

        try check(container)
    }

    @Test(arguments: DataTests.containers)
    func `Edition of every published content is encoded and decoded`(
        container: any DecodableContainer.Type,
    ) throws {
        func editions(of content: some PublishedContent) throws -> [Edition] {
            try [Edition.legacy, .modern].map { edition in
                var content = content
                content.edition = edition
                return try JSONDecoder().decode(type(of: content), from: JSONEncoder().encode(content)).edition
            }
        }

        func check<Container: DecodableContainer>(_: Container.Type) throws {
            let containers = try Self.urls(at: Container.location).map { try Self.decode(Container.self, at: $0) }

            // One of each kind is enough, because each has a single implementation.
            for collection in Container.collections {
                let content = containers.lazy.compactMap { collection.content(of: $0).first }.first
                if let content = content as? any PublishedContent {
                    #expect(try editions(of: content) == [.legacy, .modern], "\(collection.entity)")
                }
            }
        }

        try check(container)
    }

    @Test(arguments: DataTests.copyableContainers)
    func `Every copy is resolved`(container: any CopyableContentContainer.Type) throws {
        func check<Container: CopyableContentContainer>(_: Container.Type) throws {
            let containers = try Self.decodeResolvingCopies(Container.self)
            #expect(try containers.count == Self.urls(at: Container.location).count)

            // Every source in the data is known, so all of the content knows its edition.
            for collection in Container.collections {
                let contents = containers.values.flatMap { collection.content(of: $0) }
                for content in contents.compactMap({ $0 as? any EditionStoring }) {
                    #expect(content._edition != nil, "\(content.uid)")
                }
            }
        }

        try check(container)
    }

    @Test
    func `Decode actions`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Actions.jsonPath)
        let actions = try Self.decode(Actions.self, at: url)
        #expect(!actions.actions.isEmpty)
    }

    @Test
    func `Every action in the Player's Handbook is known`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Actions.jsonPath)
        let actions = try Self.decode(Actions.self, at: url)
        let names = Set(actions.actions.filter { ["PHB", "XPHB"].contains($0.source) }.map(\.name))
        #expect(names.filter { Action(option: $0) == nil } == [])
    }

    @Test
    func `Action rules keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "action",
            at: directory.appending(path: Actions.jsonPath),
            for: Action.Rules.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode adventures`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Adventures.jsonPath)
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
            at: directory.appending(path: Adventures.jsonPath),
            for: Adventure.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode backgrounds`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Backgrounds.jsonPath)
        let backgrounds = try JSONDecoder().decode(
            Backgrounds.self,
            from: Data(contentsOf: url),
            configuration: CopyDecodingConfiguration(editions: Self.editions),
        )
        #expect(!backgrounds.backgrounds.isEmpty)
    }

    @Test
    func `Background keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "background",
            at: directory.appending(path: Backgrounds.jsonPath),
            for: Background.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode books`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Books.jsonPath)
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
            at: directory.appending(path: Books.jsonPath),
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

    @Test(arguments: DataTests.bestiaryPaths)
    func `Decode bestiary`(path: String) throws {
        let bestiaryIndexURL = try #require(Self.bestiaryIndexURL)
        let url = bestiaryIndexURL.deletingLastPathComponent().appending(path: path)
        // Some sources have an empty bestiary, so success is simply decoding without error.
        _ = try Self.decode(Bestiary.self, at: url)
    }

    @Test
    func `Resolve copies in every bestiary`() throws {
        let directory = try #require(Self.directory)
        let templates = try Self.decode(
            CreatureTemplates.self,
            at: directory.appending(path: CreatureTemplates.jsonPath),
        )
        let bestiaries = try Self.decodeResolvingCopies(Bestiary.self, configuration: CopyDecodingConfiguration(
            templates: Dictionary(templates.templates.map { ($0.uid, $0) }, uniquingKeysWith: { first, _ in first }),
            editions: Self.editions,
        ))
        #expect(bestiaries.count == Self.bestiaryPaths.count)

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
        let url = directory.appending(path: CreatureTemplates.jsonPath)
        let templates = try Self.decode(CreatureTemplates.self, at: url)
        #expect(!templates.templates.isEmpty)
        #expect(!templates.legendaryGroupTemplates.isEmpty)
    }

    @Test
    func `Encode creature templates`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: CreatureTemplates.jsonPath)
        let templates = try Self.decode(CreatureTemplates.self, at: url)
        let data = try JSONEncoder().encode(templates)
        #expect(try JSONDecoder().decode(CreatureTemplates.self, from: data) == templates)
    }

    @Test
    func `Creature template keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "monsterTemplate",
            at: directory.appending(path: CreatureTemplates.jsonPath),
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
        #expect(containers.count == Self.classPaths.count)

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

        // Some subclasses hold their own fluff, which isn't handled yet.
        #expect(try Self.unknownKeys(in: "subclass", at: url, for: Subclass.CodingKeys.self)
            .subtracting(["fluff"]) == [])
    }

    @Test
    func `Decode cults and boons`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: CultsAndBoons.jsonPath)
        let cultsAndBoons = try Self.decode(CultsAndBoons.self, at: url)
        #expect(!cultsAndBoons.cults.isEmpty)
        #expect(!cultsAndBoons.boons.isEmpty)
    }

    @Test
    func `Cult keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "cult",
            at: directory.appending(path: CultsAndBoons.jsonPath),
            for: Cult.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Boon keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "boon",
            at: directory.appending(path: CultsAndBoons.jsonPath),
            for: Boon.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode decks`() throws {
        let directory = try #require(Self.directory)
        let decks = try JSONDecoder().decode(
            Decks.self,
            from: Data(contentsOf: directory.appending(path: Decks.jsonPath)),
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
            at: directory.appending(path: Decks.jsonPath),
            for: Deck.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Card keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "card",
            at: directory.appending(path: Decks.jsonPath),
            for: Card.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode deities`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Deities.jsonPath)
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
            at: directory.appending(path: Deities.jsonPath),
            for: Deity.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode encounter tables`() throws {
        let directory = try #require(Self.directory)
        let groups = try Self.decode(EncounterTables.self, at: directory.appending(path: EncounterTables.jsonPath))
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
            at: directory.appending(path: EncounterTables.jsonPath),
            for: EncounterTableGroup.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode legendary groups`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: LegendaryGroups.jsonPath)
        let templates = try Self.decode(
            CreatureTemplates.self,
            at: directory.appending(path: CreatureTemplates.jsonPath),
        )
        let legendaryGroups = try JSONDecoder().decode(
            LegendaryGroups.self,
            from: Data(contentsOf: url),
            configuration: CopyDecodingConfiguration(
                templates: templates.legendaryGroupTemplates.reduce(into: [:]) { $0[$1.uid] = $1 },
                editions: Self.editions,
            ),
        ).legendaryGroups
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
            at: directory.appending(path: LegendaryGroups.jsonPath),
            for: LegendaryGroup.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode loot tables`() throws {
        let directory = try #require(Self.directory)
        let loot = try Self.decode(LootTables.self, at: directory.appending(path: LootTables.jsonPath))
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
        let loot = try Self.decode(LootTables.self, at: directory.appending(path: LootTables.jsonPath))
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
        let url = directory.appending(path: LootTables.jsonPath)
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
        let url = directory.appending(path: Skills.jsonPath)
        let skills = try Self.decode(Skills.self, at: url)
        #expect(!skills.skills.isEmpty)
    }

    @Test
    func `Skill rules keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "skill",
            at: directory.appending(path: Skills.jsonPath),
            for: Skill.Rules.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode conditions and diseases`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: ConditionsAndDiseases.jsonPath)
        let conditionsAndDiseases = try Self.decode(ConditionsAndDiseases.self, at: url)
        #expect(!conditionsAndDiseases.conditions.isEmpty)
        #expect(!conditionsAndDiseases.diseases.isEmpty)
        #expect(!conditionsAndDiseases.statuses.isEmpty)
    }

    @Test
    func `Condition, disease, and status keys are all known`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: ConditionsAndDiseases.jsonPath)
        #expect(try Self.unknownKeys(in: "condition", at: url, for: Condition.Rules.CodingKeys.self) == [])
        #expect(try Self.unknownKeys(in: "disease", at: url, for: Disease.Rules.CodingKeys.self) == [])
        #expect(try Self.unknownKeys(in: "status", at: url, for: Status.Rules.CodingKeys.self) == [])
    }

    @Test
    func `Decode items`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Items.jsonPath)
        let items = try JSONDecoder().decode(
            Items.self,
            from: Data(contentsOf: url),
            configuration: Items.DecodingConfiguration(editions: Self.editions),
        )
        #expect(!items.items.isEmpty)
        #expect(!items.groups.isEmpty)
    }

    @Test
    func `Shared item text is all known`() throws {
        let directory = try #require(Self.directory)
        let baseItems = try Self.decode(BaseItems.self, at: directory.appending(path: BaseItems.jsonPath))
        let items = try Self.decode(Items.self, at: directory.appending(path: Items.jsonPath))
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
            at: directory.appending(path: Items.jsonPath),
            for: Item.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Item group keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "itemGroup",
            at: directory.appending(path: Items.jsonPath),
            for: Item.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode base items`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: BaseItems.jsonPath)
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
            at: directory.appending(path: BaseItems.jsonPath),
            for: Item.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Item property keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "itemProperty",
            at: directory.appending(path: BaseItems.jsonPath),
            for: ItemProperty.Rules.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Item type keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "itemType",
            at: directory.appending(path: BaseItems.jsonPath),
            for: ItemType.Rules.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Item type addition keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "itemTypeAdditionalEntries",
            at: directory.appending(path: BaseItems.jsonPath),
            for: ItemType.AdditionalRules.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Shared item text keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "itemEntry",
            at: directory.appending(path: BaseItems.jsonPath),
            for: ItemEntry.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Item mastery keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "itemMastery",
            at: directory.appending(path: BaseItems.jsonPath),
            for: ItemMastery.Rules.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode magic variants`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: MagicVariants.jsonPath)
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
        let baseItems = try Self.decode(BaseItems.self, at: directory.appending(path: BaseItems.jsonPath))
        let magicVariants = try Self.decode(MagicVariants.self, at: directory.appending(path: MagicVariants.jsonPath))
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
        let baseItems = try Self.decode(BaseItems.self, at: directory.appending(path: BaseItems.jsonPath))
        let magicVariants = try Self.decode(MagicVariants.self, at: directory.appending(path: MagicVariants.jsonPath))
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
            at: directory.appending(path: MagicVariants.jsonPath),
            for: MagicVariant.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode name tables`() throws {
        let directory = try #require(Self.directory)
        let groups = try Self.decode(NameTables.self, at: directory.appending(path: NameTables.jsonPath)).groups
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
            at: directory.appending(path: NameTables.jsonPath),
            for: NameTableGroup.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode senses`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Senses.jsonPath)
        let senses = try Self.decode(Senses.self, at: url)
        #expect(!senses.senses.isEmpty)
    }

    @Test
    func `Sense rules keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "sense",
            at: directory.appending(path: Senses.jsonPath),
            for: Sense.Rules.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode objects`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Objects.jsonPath)
        let objects = try Self.decode(Objects.self, at: url)
        #expect(!objects.objects.isEmpty)
    }

    @Test
    func `Object keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "object",
            at: directory.appending(path: Objects.jsonPath),
            for: Object.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode rules`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Rules.jsonPath)
        let rules = try Self.decode(Rules.self, at: url)
        #expect(!rules.rules.isEmpty)
    }

    @Test
    func `Rule keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "variantrule",
            at: directory.appending(path: Rules.jsonPath),
            for: Rule.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode species`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Taxonomy.jsonPath)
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
            at: directory.appending(path: Taxonomy.jsonPath),
            for: Species.CodingKeys.self,
        )
        // Sounds aren't decoded.
        #expect(unknownKeys == ["soundClip"])
    }

    @Test
    func `Subspecies keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "subrace",
            at: directory.appending(path: Taxonomy.jsonPath),
            for: Subspecies.CodingKeys.self,
        )
        // Sounds aren't decoded.
        #expect(unknownKeys == ["soundClip"])
    }

    @Test
    func `Decode languages`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Languages.jsonPath)
        let languages = try Self.decode(Languages.self, at: url)
        #expect(!languages.languages.isEmpty)
        #expect(!languages.scripts.isEmpty)
    }

    @Test
    func `Language rules and script keys are all known`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Languages.jsonPath)
        #expect(try Self.unknownKeys(in: "language", at: url, for: Language.Rules.CodingKeys.self) == [])
        #expect(try Self.unknownKeys(in: "languageScript", at: url, for: Script.Rules.CodingKeys.self) == [])
    }

    @Test
    func `Decode traps and hazards`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: TrapsAndHazards.jsonPath)
        let trapsAndHazards = try Self.decode(TrapsAndHazards.self, at: url)
        #expect(!trapsAndHazards.traps.isEmpty)
        #expect(!trapsAndHazards.hazards.isEmpty)
    }

    @Test
    func `Trap keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "trap",
            at: directory.appending(path: TrapsAndHazards.jsonPath),
            for: Trap.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Hazard keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "hazard",
            at: directory.appending(path: TrapsAndHazards.jsonPath),
            for: Hazard.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode tables`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Tables.jsonPath)
        let tables = try Self.decode(Tables.self, at: url)
        #expect(!tables.tables.isEmpty)
    }

    @Test
    func `Table keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "table",
            at: directory.appending(path: Tables.jsonPath),
            for: Table.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode optional features`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: OptionalFeatures.jsonPath)
        let optionalFeatures = try Self.decode(OptionalFeatures.self, at: url)
        #expect(!optionalFeatures.optionalFeatures.isEmpty)
    }

    @Test
    func `Optional feature keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "optionalfeature",
            at: directory.appending(path: OptionalFeatures.jsonPath),
            for: OptionalFeature.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode psionics`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Psionics.jsonPath)
        let psionics = try Self.decode(Psionics.self, at: url)
        #expect(!psionics.psionics.isEmpty)
    }

    @Test
    func `Psionic keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "psionic",
            at: directory.appending(path: Psionics.jsonPath),
            for: Psionic.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode recipes`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Recipes.jsonPath)
        let recipes = try Self.decode(Recipes.self, at: url)
        #expect(!recipes.recipes.isEmpty)
    }

    @Test
    func `Recipe keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "recipe",
            at: directory.appending(path: Recipes.jsonPath),
            for: Recipe.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode rewards`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Rewards.jsonPath)
        let rewards = try Self.decode(Rewards.self, at: url)
        #expect(!rewards.rewards.isEmpty)
    }

    @Test
    func `Reward keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "reward",
            at: directory.appending(path: Rewards.jsonPath),
            for: Reward.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode bastion facilities`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: BastionFacilities.jsonPath)
        let facilities = try Self.decode(BastionFacilities.self, at: url)
        #expect(!facilities.facilities.isEmpty)
    }

    @Test
    func `Bastion facility keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "facility",
            at: directory.appending(path: BastionFacilities.jsonPath),
            for: BastionFacility.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }

    @Test
    func `Decode character options`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: CharacterOptions.jsonPath)
        let characterOptions = try Self.decode(CharacterOptions.self, at: url)
        #expect(!characterOptions.characterOptions.isEmpty)
    }

    @Test
    func `Character option keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "charoption",
            at: directory.appending(path: CharacterOptions.jsonPath),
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
    func `Decode spell sources`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: SpellSources.jsonPath)
        let sources = try Self.decode(SpellSources.self, at: url)
        #expect(!sources.spells.isEmpty)
    }

    @Test
    func `Decode feats`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Feats.jsonPath)
        let feats = try Self.decode(Feats.self, at: url)
        #expect(!feats.feats.isEmpty)
        // Every version that a feat writes follows it.
        #expect(feats.feats.compactMap(\.versionOf).count == feats.feats.map(\.versions.count).reduce(0, +))
        #expect(feats.feats.contains { $0.versionOf != nil })
    }

    @Test
    func `Feat keys are all known`() throws {
        let directory = try #require(Self.directory)
        let unknownKeys = try Self.unknownKeys(
            in: "feat",
            at: directory.appending(path: Feats.jsonPath),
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
        let url = directory.appending(path: Vehicles.jsonPath)
        let vehicles = try Self.decode(Vehicles.self, at: url)
        #expect(!vehicles.vehicles.isEmpty)
        #expect(!vehicles.upgrades.isEmpty)
    }

    @Test
    func `Vehicle keys are all known`() throws {
        let directory = try #require(Self.directory)
        let url = directory.appending(path: Vehicles.jsonPath)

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
            at: directory.appending(path: Vehicles.jsonPath),
            for: VehicleUpgrade.CodingKeys.self,
        )
        #expect(unknownKeys == [])
    }
}
