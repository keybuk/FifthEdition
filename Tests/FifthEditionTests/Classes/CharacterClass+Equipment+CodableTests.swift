//
//  CharacterClass+Equipment+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct CharacterClassEquipmentCodableTests {
    @Test
    func `Equipment of a 2024 class`() throws {
        try testCodable(
            json: """
            {
                "additionalFromBackground": true,
                "entries": [
                    "{@i Choose A or B:} (A) {@item Greataxe|XPHB} and 15 GP; or (B) 75 GP"
                ],
                "defaultData": [
                    {
                        "A": [
                            "greataxe|xphb",
                            {
                                "value": 1500
                            }
                        ],
                        "B": [
                            {
                                "value": 7500
                            }
                        ]
                    }
                ]
            }
            """,
            value: CharacterClass.Equipment(
                isInAdditionToBackground: true,
                entries: ["{@i Choose A or B:} (A) {@item Greataxe|XPHB} and 15 GP; or (B) 75 GP"],
                options: [
                    .choice([
                        "A": [.init(.item("greataxe|xphb")), .init(.coins(1500))],
                        "B": [.init(.coins(7500))],
                    ]),
                ],
            ),
        )
    }

    @Test
    func `Equipment of a 2014 class`() throws {
        try testCodable(
            json: """
            {
                "additionalFromBackground": true,
                "default": [
                    "{@item Leather armor|phb}"
                ],
                "defaultData": [
                    {
                        "_": [
                            "leather armor|phb"
                        ]
                    }
                ],
                "goldAlternative": "{@dice 2d4 × 10|2d4 × 10|Starting Gold}"
            }
            """,
            value: CharacterClass.Equipment(
                isInAdditionToBackground: true,
                items: ["{@item Leather armor|phb}"],
                goldAlternative: "{@dice 2d4 × 10|2d4 × 10|Starting Gold}",
                options: [.all([.init(.item("leather armor|phb"))])],
            ),
        )
    }
}
