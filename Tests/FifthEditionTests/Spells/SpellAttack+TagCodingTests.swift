//
//  SpellAttack+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct SpellAttackTagCodingTests {
    @Test(arguments: SpellAttack.tags)
    func `Tagged spell attacks`(spellAttack: SpellAttack, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: spellAttack,
            configuration: .tag,
        )
    }

    @Test
    func `Tagged spell attacks set`() throws {
        try testCodable(
            json: """
            [
                "M",
                "R"
            ]
            """,
            value: Set<SpellAttack>([
                .melee,
                .ranged,
            ]),
            configuration: .tag,
        )
    }
}
