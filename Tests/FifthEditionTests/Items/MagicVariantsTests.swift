//
//  MagicVariantsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct MagicVariantsCodableTests {
    @Test
    func `Variants and the tables of treasure they are in`() throws {
        try testCodable(
            json: """
            {
                "magicvariant": [
                    {
                        "name": "+1 Shield",
                        "requires": [
                            {
                                "type": "S"
                            }
                        ],
                        "inherits": {
                            "source": "DMG",
                            "rarity": "uncommon"
                        }
                    }
                ],
                "linkedLootTables": {
                    "DMG": {
                        "Shield +1": [
                            "Magic Item Table F"
                        ]
                    },
                    "XDMG": {
                        "+1 Shield": [
                            "armaments - rare|xdmg"
                        ]
                    }
                }
            }
            """,
            value: MagicVariants(
                [MagicVariant(
                    requirements: [.init(type: Sourced(.shield))],
                    inherited: Item(name: "+1 Shield", source: "DMG", rarity: .uncommon),
                )],
                lootTables: [
                    "Shield +1|DMG": ["Magic Item Table F|DMG"],
                    "+1 Shield|XDMG": ["Armaments - Rare|XDMG"],
                ],
            ),
        )
    }
}
