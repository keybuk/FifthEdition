//
//  BooksTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/3/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct BooksCodableTests {
    static let book = Book(
        name: "Parker's Guide",
        id: "PGtE",
        source: "PGtE",
        group: .supplement,
        published: Date(timeIntervalSince1970: 0),
        contents: [Contents("Web-Slinging")],
    )

    static let entries: [Entry] = [.section(.init(name: "Web-Slinging", entries: ["Thwip."]))]

    static let entriesJSON = """
    {
        "bookData": [
            {
                "id": "PGtE",
                "source": "PGtE",
                "data": [
                    {
                        "type": "section",
                        "name": "Web-Slinging",
                        "entries": ["Thwip."]
                    }
                ]
            }
        ]
    }
    """

    @Test
    func `Books list`() throws {
        try testCodable(
            json: """
            {
                "book": [
                    {
                        "name": "Player's Handbook",
                        "id": "PHB",
                        "source": "PHB",
                        "group": "core",
                        "published": "2014-08-19",
                        "contents": []
                    }
                ]
            }
            """,
            value: Books([
                Book(name: "Player's Handbook",
                     id: "PHB",
                     source: "PHB",
                     group: .core,
                     published: #require(DateComponents(calendar: Calendar(identifier: .iso8601),
                                                        year: 2014,
                                                        month: 8,
                                                        day: 19).date),
                     contents: []),
            ]),
        )
    }

    @Test
    func `Book with its text`() throws {
        var book = Self.book
        book.published = try #require(DateComponents(calendar: Calendar(identifier: .iso8601),
                                                     year: 2024,
                                                     month: 9,
                                                     day: 17).date)
        book.entries = Self.entries
        try testCodable(
            json: """
            {
                "book": [
                    {
                        "name": "Parker's Guide",
                        "id": "PGtE",
                        "source": "PGtE",
                        "group": "supplement",
                        "published": "2024-09-17",
                        "contents": [{"name": "Web-Slinging"}]
                    }
                ],
                "bookData": [
                    {
                        "id": "PGtE",
                        "source": "PGtE",
                        "data": [
                            {
                                "type": "section",
                                "name": "Web-Slinging",
                                "entries": ["Thwip."]
                            }
                        ]
                    }
                ]
            }
            """,
            value: Books([book]),
        )
    }

    @Test
    func `Text is added to the book from the configuration`() throws {
        var other = Self.book
        other.id = "SpideySense"
        var book = Self.book
        book.entries = Self.entries

        let books = try JSONDecoder().decode(
            Books.self,
            from: Data(Self.entriesJSON.utf8),
            configuration: [other, Self.book],
        )
        #expect(books == [book])
    }

    @Test
    func `Text of an unknown book throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Books.self, from: Data(Self.entriesJSON.utf8))
        }
    }

    @Test
    func `Neither books nor text throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Books.self, from: Data("{}".utf8), configuration: [Self.book])
        }
    }
}

struct BooksTests {
    @Test
    func `entriesPath(for:) returns the path with the identifier in lowercase`() {
        let book = Book(
            name: "Parker's Guide",
            id: "PGtE",
            source: "PGtE",
            group: .supplement,
            published: Date(timeIntervalSince1970: 0),
        )
        #expect(Books.entriesPath(for: book) == "data/book/book-pgte.json")
    }
}
