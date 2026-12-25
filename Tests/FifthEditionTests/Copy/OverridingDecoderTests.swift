//
//  OverridingDecoderTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct OverridingDecoderTests {
    /// Values of every kind that a container decodes.
    struct Values: Decodable, Equatable {
        var text: String?
        var number: Int?
        var list: [Int]?
        var nested: [String: Int]?
    }

    /// Values of the second item of an array, with those of the first that it leaves out.
    struct Pair: Decodable {
        var keys: Set<String>
        var values: Values

        init(from decoder: any Decoder) throws {
            var container = try decoder.unkeyedContainer()
            let overridden = try container.superDecoder()
            let decoder = try OverridingDecoder(container.superDecoder(), overriding: overridden)
            keys = try Set(decoder.container(keyedBy: DynamicCodingKey.self).allKeys.map(\.stringValue))
            values = try Values(from: decoder)
        }
    }

    /// Values of the second item of an array, with only the number of the first when it leaves that out.
    struct NumberedPair: Decodable {
        var keys: Set<String>
        var values: Values

        init(from decoder: any Decoder) throws {
            var container = try decoder.unkeyedContainer()
            let overridden = try container.superDecoder()
            let decoder = try OverridingDecoder(container.superDecoder(), overriding: overridden, keys: ["number"])
            keys = try Set(decoder.container(keyedBy: DynamicCodingKey.self).allKeys.map(\.stringValue))
            values = try Values(from: decoder)
        }
    }

    /// Decodes a pair of values.
    /// - Parameter json: JSON of an array of the overridden values, then those that override them.
    /// - Returns: The decoded pair.
    /// - Throws: Any error from decoding.
    static func decode(_ json: String) throws -> Pair {
        try JSONDecoder().decode(Pair.self, from: Data(json.utf8))
    }

    @Test
    func `Keys come from either decoder`() throws {
        let pair = try Self.decode(#"[{"text": "a", "number": 1}, {"list": [2, 3]}]"#)
        #expect(pair.keys == ["text", "number", "list"])
        #expect(pair.values == Values(text: "a", number: 1, list: [2, 3]))
    }

    @Test
    func `Overriding key takes the place of the other`() throws {
        let pair = try Self.decode(#"[{"text": "a", "nested": {"x": 1, "y": 2}}, {"text": "b", "nested": {"x": 3}}]"#)
        #expect(pair.values == Values(text: "b", nested: ["x": 3]))
    }

    @Test
    func `Only the keys given come from the other`() throws {
        let json = #"[{"text": "a", "number": 1}, {"list": [2, 3]}]"#
        let pair = try JSONDecoder().decode(NumberedPair.self, from: Data(json.utf8))
        #expect(pair.keys == ["number", "list"])
        #expect(pair.values == Values(number: 1, list: [2, 3]))
    }

    @Test
    func `Overriding null takes away the value`() throws {
        let pair = try Self.decode(#"[{"text": "a", "number": 1}, {"text": null}]"#)
        #expect(pair.values == Values(number: 1))
    }
}
