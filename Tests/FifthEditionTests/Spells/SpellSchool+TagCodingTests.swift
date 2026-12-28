//
//  SpellSchool+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct SpellSchoolTagCodingTests {
    @Test(arguments: SpellSchool.tags)
    func `Tagged spell schools`(spellSchool: SpellSchool, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: spellSchool,
            configuration: .tag,
        )
    }

    @Test
    func `Unknown tag is the name of a spell school`() throws {
        try testCodable(
            json: """
            "HexCraft"
            """,
            value: SpellSchool(rawValue: "HexCraft"),
            configuration: .tag,
        )
    }

    @Test
    func `Tagged spell schools set`() throws {
        try testCodable(
            json: """
            [
                "A",
                "V"
            ]
            """,
            value: Set<SpellSchool>([
                .abjuration,
                .evocation,
            ]),
            configuration: .tag,
        )
    }
}
