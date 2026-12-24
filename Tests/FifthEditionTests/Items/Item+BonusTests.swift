//
//  Item+BonusTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ItemBonusCodableTests {
    @Test
    func `Bonuses and other effects`() throws {
        try testCodable(
            json: """
            {
                "name": "Belt of Doom",
                "source": "HB",
                "resist": [
                    "fire"
                ],
                "immune": [
                    "cold"
                ],
                "vulnerable": [
                    "acid"
                ],
                "conditionImmune": [
                    "frightened"
                ],
                "ability": {
                    "static": {
                        "str": 25
                    }
                },
                "bonusAc": "+1",
                "bonusSavingThrow": "-2",
                "modifySpeed": {
                    "static": {
                        "fly": 60
                    }
                }
            }
            """,
            value: Item(
                name: "Belt of Doom",
                source: "HB",
                bonuses: [.armorClass: 1, .savingThrows: -2],
                abilityScores: .init(scores: [.strength: 25]),
                speedChanges: .init(speeds: [.fly: 60]),
                damageResistances: [.damage(.fire)],
                damageImmunities: [.damage(.cold)],
                damageVulnerabilities: [.damage(.acid)],
                conditionImmunities: [.condition(.frightened)],
            ),
        )
    }

    @Test
    func `Bonus that isn't a number`() {
        let json = """
        {
            "name": "Belt of Doom",
            "source": "HB",
            "bonusAc": "lots"
        }
        """

        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Item.self, from: Data(json.utf8))
        }
    }
}
