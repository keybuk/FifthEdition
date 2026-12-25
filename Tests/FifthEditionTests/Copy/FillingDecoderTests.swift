//
//  FillingDecoderTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct FillingDecoderTests {
    /// Values of every kind that a container decodes.
    struct Values: Decodable, Equatable {
        var text: String?
        var number: Int?
        var fraction: Double?
        var flag: Bool?
        var url: URL?
        var damage: Set<Damage>?
        var nested: [String: [String]]?
    }

    /// Value decoded with its placeholders filled.
    struct Filled<Value: Decodable>: Decodable {
        var value: Value

        init(from decoder: any Decoder) throws {
            value = try Value(from: FillingDecoder(decoder, variables: ["type": "fire", "number": "3"]))
        }
    }

    /// First item of an array, tried as a number before it is decoded as text.
    struct Tried: Decodable {
        var number: Int?
        var text: String

        init(from decoder: any Decoder) throws {
            var container = try decoder.unkeyedContainer()
            number = try? container.decode(Int.self)
            text = try container.decode(String.self)
        }
    }

    /// Decodes a value, filling its placeholders.
    /// - Parameter json: JSON of the value.
    /// - Returns: The value.
    /// - Throws: Any error from decoding.
    static func decode<Value: Decodable>(_ json: String) throws -> Value {
        try JSONDecoder().decode(Filled<Value>.self, from: Data(json.utf8)).value
    }

    @Test
    func `Strings are filled`() throws {
        #expect(try Self.decode(#"{"text": "{{type}} and {{type}}, not {{other}}"}"#)
            == Values(text: "fire and fire, not {{other}}"))
    }

    @Test
    func `Values coded as strings are filled`() throws {
        #expect(try Self.decode(#"{"url": "https://example.com/{{type}}.webp", "damage": ["{{type}}", "cold"]}"#)
            == Values(url: URL(string: "https://example.com/fire.webp"), damage: [.fire, .cold]))
    }

    @Test
    func `Nested strings are filled but not their keys`() throws {
        #expect(try Self.decode(#"{"nested": {"{{type}}": ["{{type}}", "{{number}}"]}}"#)
            == Values(nested: ["{{type}}": ["fire", "3"]]))
    }

    @Test
    func `Other values stay as they are`() throws {
        #expect(try Self.decode(#"{"text": null, "number": 1, "fraction": 0.5, "flag": true}"#)
            == Values(number: 1, fraction: 0.5, flag: true))
    }

    @Test
    func `Array stays at an item that fails to decode`() throws {
        let tried: Tried = try Self.decode(#"["{{type}}"]"#)
        #expect(tried.number == nil)
        #expect(tried.text == "fire")
    }

    @Test
    func `Entries are filled`() throws {
        #expect(try Self.decode(#"{"type": "entries", "name": "{{type}}", "entries": ["Deals {{type}} damage."]}"#)
            == Entry.entries(Entry.Entries(name: "fire", entries: ["Deals fire damage."])))
    }
}
