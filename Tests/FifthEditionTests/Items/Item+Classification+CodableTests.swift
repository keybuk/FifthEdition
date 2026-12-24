//
//  Item+Classification+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemClassificationCodableTests {
    @Test
    func `Weapon`() throws {
        try testCodable(
            json: """
            {
                "baseItem": "longsword|xphb",
                "type": "M|XPHB",
                "weaponCategory": "martial",
                "weapon": true,
                "sword": true
            }
            """,
            value: Item.Classification(
                type: Sourced(.meleeWeapon, source: "XPHB"),
                weaponCategory: .martial,
                kinds: [.sword, .weapon],
                baseItem: "Longsword|XPHB",
            ),
        )
    }

    @Test
    func `Firearm`() throws {
        try testCodable(
            json: """
            {
                "type": "R|XDMG",
                "weaponCategory": "simple",
                "age": "modern",
                "firearm": true
            }
            """,
            value: Item.Classification(
                type: Sourced(.rangedWeapon, source: "XDMG"),
                weaponCategory: .simple,
                kinds: [.firearm],
                age: .modern,
            ),
        )
    }

    @Test
    func `Poison`() throws {
        try testCodable(
            json: """
            {
                "poison": true,
                "poisonTypes": [
                    "ingested",
                    "injury"
                ]
            }
            """,
            value: Item.Classification(kinds: [.poison], poisonTypes: [.ingested, .injury]),
        )
    }

    @Test
    func `Item of two types`() throws {
        try testCodable(
            json: """
            {
                "type": "RD|DMG",
                "typeAlt": "M"
            }
            """,
            value: Item.Classification(type: Sourced(.rod, source: "DMG"), alternativeType: Sourced(.meleeWeapon)),
        )
    }
}

struct ItemClassificationInItemTests {
    @Test
    func `Classification uses the keys of the item`() throws {
        try testCodable(
            json: """
            {
                "name": "Bag of Holding",
                "source": "DMG",
                "wondrous": true
            }
            """,
            value: Item(name: "Bag of Holding", source: "DMG", classification: .init(kinds: [.wondrous])),
        )
    }
}
