//
//  Item+WeaponTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemWeaponCodableTests {
    @Test
    func `Weapon`() throws {
        try testCodable(
            json: """
            {
                "name": "Vicious Longsword",
                "source": "HB",
                "type": "M|XPHB",
                "property": [
                    "V|XPHB"
                ],
                "dmg1": "1d8",
                "dmg2": "1d10",
                "dmgType": "S",
                "mastery": [
                    "Sap|XPHB"
                ],
                "reach": 10,
                "critThreshold": 19
            }
            """,
            value: Item(
                name: "Vicious Longsword",
                source: "HB",
                classification: .init(type: Sourced(.meleeWeapon, source: "XPHB")),
                damage: .init(roll: .dice(.d8), type: .slashing),
                properties: .init(values: [Sourced(.versatile, source: "XPHB")], versatileDamage: .dice(.d10)),
                masteries: [Sourced(.sap, source: "XPHB")],
                reach: 10,
                criticalThreshold: 19,
            ),
        )
    }
}
