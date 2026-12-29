//
//  Decoder+ValueTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DecoderValueTests {
    /// Value coded with keys of its parent.
    private struct Value: Decodable, Equatable {
        /// Number that may be missing.
        var number: Int?
    }

    /// Content that has a value.
    private struct Content: Decodable {
        /// Value, unless it is empty.
        let value: Value?

        init(from decoder: any Decoder) throws {
            value = try decoder.decodeValue(Value.self, unless: Value())
        }
    }

    @Test
    func `Value with its keys is decoded`() throws {
        let content = try JSONDecoder().decode(Content.self, from: Data(#"{"name": "Rage", "number": 2}"#.utf8))
        #expect(content.value == Value(number: 2))
    }

    @Test
    func `Value without its keys is nil`() throws {
        let content = try JSONDecoder().decode(Content.self, from: Data(#"{"name": "Rage"}"#.utf8))
        #expect(content.value == nil)
    }

    @Test
    func `Invalid value throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Content.self, from: Data(#"{"number": "two"}"#.utf8))
        }
    }
}
