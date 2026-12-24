//
//  Item+Properties+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemPropertiesCodableTests {
    @Test
    func `Versatile and thrown`() throws {
        try testCodable(
            json: """
            {
                "property": [
                    "T|XPHB",
                    "V|XPHB"
                ],
                "range": "20/60",
                "dmg2": "1d8"
            }
            """,
            value: Item.Properties(
                range: .init(20, long: 60),
                values: [Sourced(.thrown, source: "XPHB"), Sourced(.versatile, source: "XPHB")],
                versatileDamage: .dice(.d8),
            ),
        )
    }

    @Test
    func `Ammunition and reload`() throws {
        try testCodable(
            json: """
            {
                "property": [
                    "AF|DMG",
                    "RLD|DMG"
                ],
                "range": "50/150",
                "reload": 15,
                "ammoType": "modern bullet|dmg"
            }
            """,
            value: Item.Properties(
                ammunition: "Modern Bullet|DMG",
                range: .init(50, long: 150),
                reload: 15,
                values: [Sourced(.firearmAmmunition, source: "DMG"), Sourced(.reload, source: "DMG")],
            ),
        )
    }
}
