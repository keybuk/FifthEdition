//
//  DataLoader.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import Foundation

/// Reads content from a 5etools source directory.
struct DataLoader {
    /// 5etools source directory.
    let directory: URL

    /// Containers whose files can each be decoded by itself.
    private static let publishedContainers: [any PublishedContentContainer.Type] = [
        Actions.self,
        BaseItems.self,
        CharacterOptions.self,
        ConditionsAndDiseases.self,
        EncounterTables.self,
        Languages.self,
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

    /// Containers whose content may be copies of that in other files, and that need no templates.
    private static let copyableContainers: [any CopyableContentContainer.Type] = [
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

    /// Reads the mundane items and the rules that items refer to.
    ///
    /// Displaying an item needs the text in the container that isn't content by itself, so isn't in ``content()``.
    /// - Returns: Items and rules.
    /// - Throws: ``LoadError`` if the file can't be read.
    func baseItems() async throws -> BaseItems {
        try decode(
            BaseItems.self,
            at: paths(at: BaseItems.location)[0],
            configuration: SourceEditions(
                books: decode(Books.self, at: Books.location.path),
                adventures: decode(Adventures.self, at: Adventures.location.path),
            ),
        )
    }

    /// Reads the content of every container.
    /// - Returns: Content of all of them.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func content() async throws -> LoadedContent {
        let books = try decode(Books.self, at: Books.location.path)
        let adventures = try decode(Adventures.self, at: Adventures.location.path)
        let editions = SourceEditions(books: books, adventures: adventures)
        let templates = try await load(CreatureTemplates.self, editions: editions)

        var corpora = LoadedContent()
        corpora.add(books)
        corpora.add(adventures)

        return try await withThrowingTaskGroup(of: LoadedContent.self) { group in
            for container in Self.publishedContainers {
                group.addTask { try await load(container, editions: editions) }
            }
            for container in Self.copyableContainers {
                group.addTask { try await loadResolvingCopies(container, editions: editions) }
            }

            // Creatures and legendary groups may apply templates, which are in a file of their own.
            group.addTask {
                let templates = templates.contents(of: CreatureTemplate.self).map { ($0.uid, $0) }
                var configuration = Bestiary.emptyConfiguration(editions: editions)
                configuration.creatures.templates = Dictionary(templates, uniquingKeysWith: { first, _ in first })
                return try await loadResolvingCopies(Bestiary.self, configuration: configuration)
            }
            group.addTask {
                let templates = templates.contents(of: LegendaryGroupTemplate.self).map { ($0.uid, $0) }
                return try await loadResolvingCopies(LegendaryGroups.self, configuration: CopyDecodingConfiguration(
                    templates: Dictionary(templates, uniquingKeysWith: { first, _ in first }),
                    editions: editions,
                ))
            }

            return try await group.reduce(into: corpora) { $0.add($1) }
        }
    }

    /// Reads the text of an adventure.
    /// - Parameter adventure: Adventure to read the text of.
    /// - Returns: The adventure with its text, or `nil` if the file doesn't have it.
    /// - Throws: ``LoadError`` if the file can't be read.
    func text(of adventure: Adventure) async throws -> Adventure? {
        let path = Adventures.entriesPath(for: adventure)
        return try decode(Adventures.self, at: path, configuration: [adventure]).adventures.first
    }

    /// Reads the text of a book.
    /// - Parameter book: Book to read the text of.
    /// - Returns: The book with its text, or `nil` if the file doesn't have it.
    /// - Throws: ``LoadError`` if the file can't be read.
    func text(of book: Book) async throws -> Book? {
        let path = Books.entriesPath(for: book)
        return try decode(Books.self, at: path, configuration: [book]).books.first
    }

    /// Transforms the content of files concurrently.
    /// - Parameters:
    ///   - paths: Paths of the files within the 5etools source.
    ///   - transform: Transforms the path of a file, returning `nil` to leave it out.
    /// - Returns: Transformed values, by path.
    /// - Throws: First error thrown by `transform`.
    private func concurrentMap<Value: Sendable>(
        _ paths: [String],
        transform: @escaping @Sendable (String) throws -> Value?,
    ) async throws -> [String: Value] {
        try await withThrowingTaskGroup(of: (String, Value?).self) { group in
            for path in paths {
                group.addTask { try (path, transform(path)) }
            }

            return try await group.reduce(into: [:]) { values, result in
                values[result.0] = result.1
            }
        }
    }

    /// Decodes a file.
    /// - Parameters:
    ///   - type: Type to decode.
    ///   - path: Path of the file within the 5etools source.
    /// - Returns: Decoded value.
    /// - Throws: ``LoadError`` if the file can't be read.
    private func decode<T: Decodable>(_ type: T.Type, at path: String) throws -> T {
        do {
            return try JSONDecoder().decode(type, from: Data(contentsOf: directory.appending(path: path)))
        } catch {
            throw LoadError(path: path, underlyingError: error)
        }
    }

    /// Decodes a file with a configuration.
    /// - Parameters:
    ///   - type: Type to decode.
    ///   - path: Path of the file within the 5etools source.
    ///   - configuration: Configuration to decode with.
    /// - Returns: Decoded value.
    /// - Throws: ``LoadError`` if the file can't be read.
    private func decode<T: DecodableWithConfiguration>(
        _ type: T.Type,
        at path: String,
        configuration: T.DecodingConfiguration,
    ) throws -> T {
        do {
            let data = try Data(contentsOf: directory.appending(path: path))
            return try JSONDecoder().decode(type, from: data, configuration: configuration)
        } catch {
            throw LoadError(path: path, underlyingError: error)
        }
    }

    /// Reads the content of a container from each of its files.
    /// - Parameters:
    ///   - type: Type of the container.
    ///   - editions: Edition of each source.
    /// - Returns: Content of every file.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    private func load<Container: PublishedContentContainer>(
        _: Container.Type,
        editions: SourceEditions,
    ) async throws -> LoadedContent {
        let containers = try await concurrentMap(paths(of: Container.self)) { path in
            try decode(Container.self, at: path, configuration: editions)
        }
        return containers.values.reduce(into: LoadedContent()) { $0.add($1) }
    }

    /// Reads the content of a container from each of its files, resolving copies.
    /// - Parameters:
    ///   - type: Type of the container.
    ///   - editions: Edition of each source.
    /// - Returns: Content of every file.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    private func loadResolvingCopies<Container: CopyableContentContainer>(
        _ type: Container.Type,
        editions: SourceEditions,
    ) async throws -> LoadedContent {
        try await loadResolvingCopies(type, configuration: Container.emptyConfiguration(editions: editions))
    }

    /// Reads the content of a container from each of its files, resolving copies.
    /// - Parameters:
    ///   - type: Type of the container.
    ///   - configuration: Configuration to start from, holding any templates that the copies apply.
    /// - Returns: Content of every file.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    private func loadResolvingCopies<Container: CopyableContentContainer>(
        _: Container.Type,
        configuration: Container.DecodingConfiguration,
    ) async throws -> LoadedContent {
        var configuration = configuration
        var content = LoadedContent()

        // Content may be a copy of that in another file, so each file that needs more is retried once those that can be
        // decoded have been.
        var pending = try paths(of: Container.self)
        while !pending.isEmpty {
            let containers = try await concurrentMap(pending) { [configuration] path in
                do {
                    return try decode(Container.self, at: path, configuration: configuration)
                } catch let error as LoadError where error.underlyingError is UnresolvedCopiesError {
                    return nil
                }
            }

            for container in containers.values {
                content.add(container)
                container.addParents(to: &configuration)
            }

            let unresolved = pending.filter { containers[$0] == nil }
            if unresolved.count == pending.count {
                // Nothing more can be resolved, so decode one again for its error.
                _ = try decode(Container.self, at: unresolved[0], configuration: configuration)
            }
            pending = unresolved
        }

        return content
    }

    /// Returns the files at a location.
    /// - Parameter location: Where the files are found.
    /// - Returns: Paths of the files within the 5etools source.
    /// - Throws: ``LoadError`` if the index of the files can't be read.
    private func paths(at location: ContentLocation) throws -> [String] {
        switch location {
        case let .indexed(indexPath, basePath):
            try decode(Index.self, at: indexPath).entries.values.sorted().map { "\(basePath)/\($0)" }
        case let .shared(path):
            [path]
        }
    }

    /// Returns the files that hold the collections of a container.
    /// - Parameter type: Type of the container.
    /// - Returns: Paths of the files within the 5etools source.
    /// - Throws: ``LoadError`` if the index of the files can't be read.
    private func paths<Container: ContentContainer>(of _: Container.Type) throws -> [String] {
        try Set(Container.collections.compactMap(\.location)).flatMap(paths(at:))
    }
}
