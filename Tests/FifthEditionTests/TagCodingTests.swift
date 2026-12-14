//
//  TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/13/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct TagCodingTests {
    enum Species: String, TagCoding {
        case human
        case dwarf
        case elf
        case hobbit
        case tiefling

        static let tags: [(Species, String)] = [
            (.human, "H"),
            (.dwarf, "D"),
            (.elf, "E"),
            (.hobbit, "O"),
        ]
    }

    @Test(arguments: Species.tags)
    func `value(for:) returns value for tag`(value: Species, tag: String) {
        #expect(Species.value(for: tag) == value)
    }

    @Test
    func `value(for:) returns nil for unknown tag`() {
        #expect(Species.value(for: "X") == nil)
    }

    @Test(arguments: Species.tags)
    func `tag(for:) returns tag for value`(value: Species, tag: String) {
        #expect(Species.tag(for: value) == tag)
    }

    @Test
    func `tag(for:) returns nil for value without tag`() {
        #expect(Species.tag(for: .tiefling) == nil)
    }

    @Test(arguments: Species.tags)
    func `Implement CodableWithConfiguration with TagCoding`(species: Species, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: species,
            configuration: .tag,
        )
    }

    @Test
    func `init(from:configuration:) throws error when decoding unknown tag`() {
        let json = """
        "X"
        """
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Species.self,
                                     from: #require(json.data(using: .utf8)),
                                     configuration: .tag)
        }
    }

    @Test
    func `encode(to:configuration:) throws error when value has no tag`() {
        #expect(throws: EncodingError.self) {
            try JSONEncoder().encode(Species.tiefling, configuration: .tag)
        }
    }

    @Test
    func `Set of tagged values`() throws {
        try testCodable(
            json: """
            [
                "H",
                "O"
            ]
            """,
            value: Set<Species>([.human, .hobbit]),
            configuration: .tag,
        )
    }

    @Test
    func `Empty set of tagged values`() throws {
        try testCodable(
            json: """
            [
            ]
            """,
            value: Set<Species>([]),
            configuration: .tag,
        )
    }

    @Test
    func `Unknown tag in set`() {
        let json = """
        [
            "X"
        ]
        """
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Set<Species>.self,
                                     from: #require(json.data(using: .utf8)),
                                     configuration: .tag)
        }
    }
}
