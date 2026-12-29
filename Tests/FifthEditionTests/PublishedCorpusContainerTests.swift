//
//  PublishedCorpusContainerTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import Foundation
import Testing

struct PublishedCorpusContainerTests {
    /// Decodes the text of everything in a container.
    /// - Parameters:
    ///   - container: Container of books or adventures without their text.
    ///   - files: Contents of the data files, by path.
    /// - Returns: Containers with the text, one for each file.
    static func containersWithText<Container: PublishedCorpusContainer>(
        of container: Container,
        from files: [String: String],
    ) throws -> [Container] {
        let corpora = Container.collections.flatMap { $0.content(of: container) }.compactMap { $0 as? Container.Corpus }
        return try corpora.map { corpus in
            let json = try #require(files[Container.entriesPath(for: corpus)])
            return try JSONDecoder().decode(Container.self, from: Data(json.utf8), configuration: container)
        }
    }

    @Test
    func `Text of books`() throws {
        let book = Book(
            name: "Parker's Guide",
            id: "PGtE",
            source: "PGtE",
            group: .supplement,
            published: Date(timeIntervalSince1970: 0),
        )
        var bookWithText = book
        bookWithText.entries = ["Thwip."]

        let books = try Self.containersWithText(of: [book] as Books, from: [
            "data/book/book-pgte.json": """
            {"bookData": [{"id": "PGtE", "source": "PGtE", "data": ["Thwip."]}]}
            """,
        ])
        #expect(books == [[bookWithText]])
    }

    @Test
    func `Text of adventures`() throws {
        let adventure = Adventure(
            name: "Parker's Guide",
            id: "PGtE",
            source: "PGtE",
            group: .supplement,
            published: Date(timeIntervalSince1970: 0),
            level: .range(1...5),
            storyline: .init(rawValue: "SpideySense"),
        )
        var adventureWithText = adventure
        adventureWithText.entries = ["Thwip."]

        let adventures = try Self.containersWithText(of: [adventure] as Adventures, from: [
            "data/adventure/adventure-pgte.json": """
            {"adventureData": [{"id": "PGtE", "source": "PGtE", "data": ["Thwip."]}]}
            """,
        ])
        #expect(adventures == [[adventureWithText]])
    }
}
