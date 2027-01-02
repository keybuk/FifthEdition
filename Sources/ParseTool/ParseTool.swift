//
//  ParseTool.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/8/26.
//

import ArgumentParser
import FifthEdition
import Foundation

/// Command that decodes 5etools data and homebrew files, reporting the files that fail to decode.
@main
struct ParseTool: ParsableCommand {
    /// Containers of content that homebrew may copy, and that need no templates.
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
        Objects.self,
        Psionics.self,
        Recipes.self,
        Rewards.self,
        Spells.self,
        Taxonomy.self,
        Vehicles.self,
    ]

    /// Directory of the 5etools source.
    @Option(help: "5etools source directory.", transform: URL.init(fileURLWithPath:))
    var dataDirectory: URL

    /// Directory of a 5etools homebrew repository.
    @Option(help: "Homebrew directory.", transform: URL.init(fileURLWithPath:))
    var homebrewDirectory: URL?

    /// Homebrew file to decode.
    @Option(help: "Homebrew file to parse.", transform: URL.init(fileURLWithPath:))
    var homebrewFile: URL?

    /// Checks that the directories and file given exist and hold 5etools data.
    /// - Throws: `ValidationError` naming the directory or file that is missing or does not hold 5etools data.
    func validate() throws {
        guard FileManager.default.fileExists(atPath: dataDirectory.path(percentEncoded: false)) else {
            throw ValidationError("\(dataDirectory.path(percentEncoded: false)) does not exist")
        }

        let bestiaryURL = dataDirectory.appending(path: Bestiary.location.path)
        guard FileManager.default.fileExists(atPath: bestiaryURL.path(percentEncoded: false)) else {
            throw ValidationError("\(dataDirectory.path(percentEncoded: false)) is not 5etools source")
        }

        if let homebrewDirectory {
            guard FileManager.default.fileExists(atPath: homebrewDirectory.path(percentEncoded: false)) else {
                throw ValidationError("\(homebrewDirectory.path(percentEncoded: false)) does not exist")
            }

            let sourcesIndexURL = homebrewDirectory.appending(path: "_generated/index-sources.json")
            guard FileManager.default.fileExists(atPath: sourcesIndexURL.path(percentEncoded: false)) else {
                throw ValidationError("\(dataDirectory.path(percentEncoded: false)) is not 5etools homebrew")
            }
        }

        if let homebrewFile {
            var isDirectory: ObjCBool = false
            guard FileManager.default.fileExists(atPath: homebrewFile.path(percentEncoded: false),
                                                 isDirectory: &isDirectory),
                isDirectory.boolValue == false
            else {
                throw ValidationError("\(homebrewFile.path(percentEncoded: false)) does not exist or is not a file")
            }
        }
    }

    /// Decodes the data and homebrew files given.
    /// - Throws: `ExitCode.failure` if any file fails to decode.
    func run() throws {
        var configuration = Homebrew.emptyConfiguration()
        var failures = parseDataDirectory(configuration: &configuration)
        failures += parseHomebrewDirectory(configuration: &configuration)
        failures += parseHomebrewFile(configuration: configuration)
        if failures > 0 {
            fputs("\(failures) file(s) failed to decode\n", stderr)
            throw ExitCode.failure
        }
    }

    /// Decodes the files of the 5etools source.
    /// - Parameter configuration: Configuration to which the content that homebrew may copy is added.
    /// - Returns: The number of files that failed to decode.
    func parseDataDirectory(configuration: inout Homebrew.DecodingConfiguration) -> Int {
        let decoder = JSONDecoder()
        var failures = 0
        var adventures: Adventures = []
        var books: Books = []

        do {
            let adventuresURL = dataDirectory.appending(path: Adventures.location.path)
            let adventuresData = try Data(contentsOf: adventuresURL)
            adventures = try decoder.decode(Adventures.self, from: adventuresData)

            for adventure in adventures.adventures {
                checkAdventure(adventure)
            }
        } catch {
            fputs("\(Adventures.location.path): \(error)\n", stderr)
            failures += 1
        }

        do {
            let booksURL = dataDirectory.appending(path: Books.location.path)
            let booksData = try Data(contentsOf: booksURL)
            books = try decoder.decode(Books.self, from: booksData)

            for book in books.books {
                checkBook(book)
            }
        } catch {
            fputs("\(Books.location.path): \(error)\n", stderr)
            failures += 1
        }

        let editions = SourceEditions(books: books, adventures: adventures)
        configuration = Homebrew.emptyConfiguration(editions: editions)

        do {
            let bestiaryFiles = try files(at: Bestiary.location)

            let templatesData = try Data(contentsOf: dataDirectory.appending(path: CreatureTemplates.location.path))
            let templates = try decoder.decode(CreatureTemplates.self, from: templatesData, configuration: editions)
            configuration.creatures.creatures.templates = templates.templates.reduce(into: [:]) { $0[$1.uid] = $1 }
            configuration.legendaryGroups.templates = templates.legendaryGroupTemplates
                .reduce(into: [:]) { $0[$1.uid] = $1 }

            failures += decodeResolvingCopies(
                Bestiary.self,
                at: bestiaryFiles,
                configuration: &configuration.creatures,
            ) { source, bestiary in
                print()
                print("🦍 \(source)")
                for creature in bestiary.creatures {
                    checkCreature(creature)
                }
            }
        } catch {
            fputs("\(Bestiary.location.path) \(error)\n", stderr)
            failures += 1
        }

        // The rest of the content is only needed for homebrew to copy.
        if homebrewDirectory != nil || homebrewFile != nil {
            failures += parseParents(editions: editions, configuration: &configuration)
        }

        return failures
    }

    /// Decodes the content that homebrew may copy, other than creatures.
    /// - Parameters:
    ///   - editions: Edition of each source.
    ///   - configuration: Configuration to which the content is added.
    /// - Returns: The number of files that failed to decode.
    func parseParents(editions: SourceEditions, configuration: inout Homebrew.DecodingConfiguration) -> Int {
        var failures = 0

        do {
            failures += try decodeResolvingCopies(
                LegendaryGroups.self,
                at: files(at: LegendaryGroups.location),
                configuration: &configuration.legendaryGroups,
            )
        } catch {
            fputs("\(LegendaryGroups.location.path): \(error)\n", stderr)
            failures += 1
        }

        do {
            let baseItemsData = try Data(contentsOf: dataDirectory.appending(path: BaseItems.location.path))
            let baseItems = try JSONDecoder().decode(BaseItems.self, from: baseItemsData, configuration: editions)
            Homebrew.addParents(baseItems.items, of: .baseItem, to: &configuration)
        } catch {
            fputs("\(BaseItems.location.path): \(error)\n", stderr)
            failures += 1
        }

        for container in Self.copyableContainers {
            do {
                failures += try parseParents(in: container, editions: editions, configuration: &configuration)
            } catch {
                fputs("\(container): \(error)\n", stderr)
                failures += 1
            }
        }

        return failures
    }

    /// Decodes the content of one kind of container, for homebrew to copy.
    /// - Parameters:
    ///   - type: Type of the container.
    ///   - editions: Edition of each source.
    ///   - configuration: Configuration to which the content is added.
    /// - Returns: The number of files that failed to decode.
    /// - Throws: Any error from finding the files.
    func parseParents<Container: CopyableContentContainer>(
        in _: Container.Type,
        editions: SourceEditions,
        configuration: inout Homebrew.DecodingConfiguration,
    ) throws -> Int {
        var containerConfiguration = Container.emptyConfiguration(editions: editions)
        return try decodeResolvingCopies(
            Container.self,
            at: Set(Container.collections.compactMap(\.location)).flatMap(files(at:)),
            configuration: &containerConfiguration,
        ) { _, container in
            for collection in Container.collections {
                Homebrew.addParents(collection.content(of: container), of: collection.entity, to: &configuration)
            }
        }
    }

    /// Returns the files at a location.
    /// - Parameter location: Where the files are found.
    /// - Returns: Name and URL of each file.
    /// - Throws: Any error from reading the index of the files.
    func files(at location: ContentLocation) throws -> [(name: String, url: URL)] {
        switch location {
        case let .indexed(indexPath, basePath):
            let indexData = try Data(contentsOf: dataDirectory.appending(path: indexPath))
            let index = try JSONDecoder().decode(Index.self, from: indexData)
            return index.entries.map { source, path in
                (source, dataDirectory.appending(path: basePath).appending(path: path))
            }
        case let .shared(path):
            return [(path, dataDirectory.appending(path: path))]
        }
    }

    /// Decodes the files of a container, resolving copies of content in any of them.
    /// - Parameters:
    ///   - type: Type of the container.
    ///   - files: Name and URL of each file.
    ///   - configuration: Configuration to decode with, to which the content of each file is added.
    ///   - body: Closure called with the name of each file, and the container decoded from it.
    /// - Returns: The number of files that failed to decode.
    func decodeResolvingCopies<Container: CopyableContentContainer>(
        _: Container.Type,
        at files: [(name: String, url: URL)],
        configuration: inout Container.DecodingConfiguration,
        body: (String, Container) -> Void = { _, _ in },
    ) -> Int {
        let decoder = JSONDecoder()
        var failures = 0

        // Copies may need the content of other files, so try those again once the others are decoded.
        var pending = files
        while !pending.isEmpty {
            var unresolved: [(file: (name: String, url: URL), error: UnresolvedCopiesError)] = []
            for file in pending {
                do {
                    let container = try decoder.decode(
                        Container.self,
                        from: Data(contentsOf: file.url),
                        configuration: configuration,
                    )
                    container.addParents(to: &configuration)
                    body(file.name, container)
                } catch let error as UnresolvedCopiesError {
                    unresolved.append((file, error))
                } catch {
                    fputs("\(file.url.lastPathComponent): \(error)\n", stderr)
                    failures += 1
                }
            }

            // Trying again only helps when something new was decoded.
            if unresolved.count == pending.count {
                for (file, error) in unresolved {
                    fputs("\(file.url.lastPathComponent): \(error)\n", stderr)
                }
                failures += unresolved.count
                break
            }
            pending = unresolved.map(\.file)
        }

        return failures
    }

    /// Decodes the files of the homebrew repository.
    /// - Parameter configuration: Configuration that holds the content of the books, to which that of the homebrew is
    ///   added.
    /// - Returns: The number of files that failed to decode.
    func parseHomebrewDirectory(configuration: inout Homebrew.DecodingConfiguration) -> Int {
        guard let homebrewDirectory else { return 0 }

        do {
            let homebrewIndexURL = homebrewDirectory.appending(path: "_generated/index-sources.json")
            let homebrewIndexData = try Data(contentsOf: homebrewIndexURL)
            let homebrewIndex = try JSONDecoder().decode(Index.self, from: homebrewIndexData)

            return decodeResolvingCopies(
                Homebrew.self,
                at: homebrewIndex.entries.map { ($0.key, homebrewDirectory.appending(path: $0.value)) },
                configuration: &configuration,
            ) { source, homebrew in
                print()
                print("🍻 \(source)")
                checkHomebrew(homebrew)
            }
        } catch {
            fputs("index-sources.json: \(error)\n", stderr)
            return 1
        }
    }

    /// Decodes the homebrew file.
    /// - Parameter configuration: Configuration that holds the content that the file may copy.
    /// - Returns: The number of files that failed to decode.
    func parseHomebrewFile(configuration: Homebrew.DecodingConfiguration) -> Int {
        guard let homebrewFile else { return 0 }

        do {
            let homebrewData = try Data(contentsOf: homebrewFile)
            let homebrew = try JSONDecoder().decode(Homebrew.self, from: homebrewData, configuration: configuration)

            checkHomebrew(homebrew)
        } catch {
            fputs("\(homebrewFile.lastPathComponent): \(error)\n", stderr)
            return 1
        }

        return 0
    }

    /// Prints the adventures, books and creatures of a homebrew file.
    /// - Parameter homebrew: Decoded homebrew file.
    func checkHomebrew(_ homebrew: Homebrew) {
        for adventure in homebrew.adventures {
            checkAdventure(adventure)
        }

        for book in homebrew.books {
            checkBook(book)
        }

        for creature in homebrew.creatures {
            checkCreature(creature)
        }
    }

    /// Prints the name of an adventure.
    /// - Parameter adventure: Adventure to print.
    func checkAdventure(_ adventure: Adventure) {
        print("📗 \(adventure.name)")
    }

    /// Prints the name of a book.
    /// - Parameter book: Book to print.
    func checkBook(_ book: Book) {
        print("📕 \(book.name)")
    }

    /// Prints the name of a creature.
    /// - Parameter creature: Creature to print.
    func checkCreature(_ creature: Creature) {
        print("🧌 \(creature.name)")
    }
}
