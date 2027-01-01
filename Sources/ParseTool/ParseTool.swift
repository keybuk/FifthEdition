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
        let failures = parseDataDirectory() + parseHomebrewDirectory() + parseHomebrewFile()
        if failures > 0 {
            fputs("\(failures) file(s) failed to decode\n", stderr)
            throw ExitCode.failure
        }
    }

    /// Returns the number of files that failed to decode.
    func parseDataDirectory() -> Int {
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

        do {
            let bestiaryIndexURL = dataDirectory.appending(path: Bestiary.location.path)
            let bestiaryIndexData = try Data(contentsOf: bestiaryIndexURL)
            let bestiaryIndex = try decoder.decode(Index.self, from: bestiaryIndexData)

            let editions = SourceEditions(books: books, adventures: adventures)
            let templatesData = try Data(contentsOf: dataDirectory.appending(path: CreatureTemplates.location.path))
            let templates = try decoder.decode(CreatureTemplates.self, from: templatesData, configuration: editions)
            var configuration = CopyDecodingConfiguration<Creature>(
                templates: templates.templates.reduce(into: [:]) { $0[$1.uid] = $1 },
                editions: editions,
            )

            // Copies may need the creatures of other bestiaries, so try those again once the others are decoded.
            var pending = Array(bestiaryIndex.entries)
            while !pending.isEmpty {
                var unresolved: [(source: String, path: String)] = []
                var unresolvedError: UnresolvedCopiesError?
                for (source, path) in pending {
                    do {
                        let bestiaryURL = bestiaryIndexURL.deletingLastPathComponent().appending(path: path)
                        let bestiaryData = try Data(contentsOf: bestiaryURL)
                        let bestiary = try decoder.decode(
                            Bestiary.self,
                            from: bestiaryData,
                            configuration: configuration,
                        )
                        bestiary.addParents(to: &configuration)

                        print()
                        print("🦍 \(source)")
                        for creature in bestiary.creatures {
                            checkCreature(creature)
                        }
                    } catch let error as UnresolvedCopiesError {
                        unresolved.append((source, path))
                        unresolvedError = error
                    } catch {
                        fputs("\(path): \(error)\n", stderr)
                        failures += 1
                    }
                }

                // Trying again only helps when something new was decoded.
                if unresolved.count == pending.count, let unresolvedError {
                    let paths = unresolved.map(\.path).joined(separator: ", ")
                    fputs("\(paths): \(unresolvedError)\n", stderr)
                    failures += unresolved.count
                    break
                }
                pending = unresolved.map { (key: $0.source, value: $0.path) }
            }
        } catch {
            fputs("\(Bestiary.location.path) \(error)\n", stderr)
            failures += 1
        }

        return failures
    }

    /// Returns the number of files that failed to decode.
    func parseHomebrewDirectory() -> Int {
        guard let homebrewDirectory else { return 0 }

        let decoder = JSONDecoder()
        var failures = 0

        do {
            let homebrewIndexURL = homebrewDirectory.appending(path: "_generated/index-sources.json")
            let homebrewIndexData = try Data(contentsOf: homebrewIndexURL)
            let homebrewIndex = try decoder.decode(Index.self, from: homebrewIndexData)

            for (source, path) in homebrewIndex.entries {
                print()
                print("🍻 \(source)")

                do {
                    let homebrewURL = homebrewDirectory.appending(path: path)
                    let homebrewData = try Data(contentsOf: homebrewURL)
                    let homebrew = try decoder.decode(Homebrew.self, from: homebrewData)

                    checkHomebrew(homebrew)
                } catch {
                    fputs("\(path): \(error)\n", stderr)
                    failures += 1
                }
            }
        } catch {
            fputs("index-sources.json: \(error)\n", stderr)
            failures += 1
        }

        return failures
    }

    /// Returns the number of files that failed to decode.
    func parseHomebrewFile() -> Int {
        guard let homebrewFile else { return 0 }

        let decoder = JSONDecoder()

        do {
            let homebrewData = try Data(contentsOf: homebrewFile)
            let homebrew = try decoder.decode(Homebrew.self, from: homebrewData)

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
