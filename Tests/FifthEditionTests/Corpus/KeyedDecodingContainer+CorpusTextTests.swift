//
//  KeyedDecodingContainer+CorpusTextTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct KeyedDecodingContainerCorpusTextTests {
    /// Decodes the text of the books in the configuration, of which the first is in the container, and the rest not.
    struct Container: DecodableWithConfiguration {
        enum CodingKeys: String, CodingKey {
            case text
        }

        var books: [Book]

        init(from decoder: any Decoder, configuration: [Book]) throws {
            books = try decoder.container(keyedBy: CodingKeys.self).decodeText(
                forKey: .text,
                of: Array(configuration.prefix(1)),
                or: Array(configuration.dropFirst()),
            )
        }
    }

    static let books = ["A", "B", "C"].map { id in
        Book(name: id, id: id, source: id, group: .other, published: Date(timeIntervalSince1970: 0))
    }

    @Test(arguments: [
        ("{}", ["A"], [[]]),
        (#"{"text": [{"id": "A", "source": "A", "data": ["a"]}]}"#, ["A"], [["a"]]),
        (#"{"text": [{"id": "C", "source": "C", "data": ["c"]}]}"#, ["A", "C"], [[], ["c"]]),
    ] as [(String, [String], [[Entry]])])
    func `decodeText adds the text to the book with its identifier`(
        json: String,
        ids: [String],
        entries: [[Entry]],
    ) throws {
        let container = try JSONDecoder().decode(
            Container.self,
            from: Data(json.utf8),
            configuration: Self.books,
        )
        #expect(container.books.map(\.id) == ids)
        #expect(container.books.map(\.entries) == entries)
    }

    @Test
    func `decodeText throws for the text of an unknown book`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                Container.self,
                from: Data(#"{"text": [{"id": "SpideySense", "source": "A", "data": ["a"]}]}"#.utf8),
                configuration: Self.books,
            )
        }
    }
}
