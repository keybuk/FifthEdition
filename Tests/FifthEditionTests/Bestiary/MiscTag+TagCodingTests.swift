//
//  MiscTag+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct MiscTagTagCodingTests {
    @Test(arguments: MiscTag.tags)
    func `Tagged misc tags`(miscTag: MiscTag, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: miscTag,
            configuration: .tag,
        )
    }

    @Test
    func `Tagged misc tags set`() throws {
        try testCodable(
            json: """
            [
                "AOE",
                "CUR"
            ]
            """,
            value: Set<MiscTag>([
                .hasAreasOfEffect,
                .inflictsCurse,
            ]),
            configuration: .tag,
        )
    }

    @Test
    func `Melee and ranged attack tags`() throws {
        try testCodable(
            json: """
            "MA"
            """,
            value: MiscTag.hasMeleeAttacks,
            configuration: .tag,
        )
        try testCodable(
            json: """
            "RA"
            """,
            value: MiscTag.hasRangedAttacks,
            configuration: .tag,
        )
    }
}
