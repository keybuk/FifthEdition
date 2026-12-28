//
//  Damage+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct DamageTagCodingTests {
    @Test(arguments: Damage.tags)
    func `Tagged damage types`(damage: Damage, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: damage,
            configuration: .tag,
        )
    }

    @Test
    func `Tagged damage type set`() throws {
        try testCodable(
            json: """
            [
                "B",
                "S"
            ]
            """,
            value: Set<Damage>([
                .bludgeoning,
                .slashing,
            ]),
            configuration: .tag,
        )
    }
}
