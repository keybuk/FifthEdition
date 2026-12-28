//
//  KeyedEncodingContainer+CorpusTextTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct KeyedEncodingContainerCorpusTextTests {
    /// Encodes only the text of books.
    struct Container: Encodable {
        enum CodingKeys: String, CodingKey {
            case text
        }

        var books: [Book]

        func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encodeText(of: books, forKey: .text)
        }
    }

    static let book = Book(
        name: "A",
        id: "A",
        source: "SRC",
        group: .other,
        published: Date(timeIntervalSince1970: 0),
    )

    @Test
    func `encodeText encodes nothing for books without text`() throws {
        let data = try JSONEncoder().encode(Container(books: [Self.book]))
        #expect(String(data: data, encoding: .utf8) == "{}")
    }

    @Test
    func `encodeText encodes the text of only the books that have it`() throws {
        var book = Self.book
        book.id = "B"
        book.entries = ["b"]
        let data = try JSONEncoder().encode(Container(books: [Self.book, book]))
        #expect(try JSONDecoder().decode([String: [CorpusText]].self, from: data) == [
            "text": [CorpusText(id: "B", source: "SRC", entries: ["b"])],
        ])
    }
}
