//
//  Item+WeaponDamage+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemWeaponDamageCodableTests {
    @Test
    func `Damage`() throws {
        try testCodable(
            json: """
            {
                "dmg1": "1d8",
                "dmgType": "S"
            }
            """,
            value: Item.WeaponDamage(roll: .dice(.d8), type: .slashing),
        )
    }

    @Test
    func `Type of damage alone`() throws {
        try testCodable(
            json: """
            {
                "dmgType": "P"
            }
            """,
            value: Item.WeaponDamage(type: .piercing),
        )
    }
}
