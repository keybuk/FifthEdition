//
//  AbilityScoreIncrease+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct AbilityScoreIncreaseCodableTests {
    @Test
    func `Particular abilities`() throws {
        try testCodable(
            json: """
            {
                "dex": 2,
                "wis": 1
            }
            """,
            value: AbilityScoreIncrease([.dexterity: 2, .wisdom: 1]),
        )
    }

    @Test
    func `Decrease`() throws {
        try testCodable(
            json: """
            {
                "str": -2
            }
            """,
            value: AbilityScoreIncrease([.strength: -2]),
        )
    }

    @Test
    func `Choice of one ability`() throws {
        try testCodable(
            json: """
            {
                "choose": {
                    "from": [
                        "int",
                        "wis",
                        "cha"
                    ]
                }
            }
            """,
            value: AbilityScoreIncrease(choice: .init(from: [.intelligence, .wisdom, .charisma])),
        )
    }

    @Test
    func `Choice of one ability to increase by more`() throws {
        try testCodable(
            json: """
            {
                "choose": {
                    "from": [
                        "str",
                        "dex",
                        "con",
                        "int",
                        "wis",
                        "cha"
                    ],
                    "amount": 2
                }
            }
            """,
            value: AbilityScoreIncrease(choice: .init(from: Set(Ability.allCases), amounts: [2])),
        )
    }

    @Test
    func `Choice of several abilities beside a particular one`() throws {
        try testCodable(
            json: """
            {
                "cha": 2,
                "choose": {
                    "from": [
                        "str",
                        "dex",
                        "con",
                        "int",
                        "wis"
                    ],
                    "count": 2
                }
            }
            """,
            value: AbilityScoreIncrease(
                [.charisma: 2],
                choice: .init(from: [.strength, .dexterity, .constitution, .intelligence, .wisdom], amounts: [1, 1]),
            ),
        )
    }

    @Test
    func `Choice of different amounts`() throws {
        try testCodable(
            json: """
            {
                "choose": {
                    "weighted": {
                        "from": [
                            "str",
                            "con",
                            "cha"
                        ],
                        "weights": [
                            2,
                            1
                        ]
                    }
                }
            }
            """,
            value: AbilityScoreIncrease(choice: .init(from: [.strength, .constitution, .charisma], amounts: [2, 1])),
        )
    }

    @Test
    func `Choice of equal weights encodes as a count`() throws {
        try testCodable(
            json: """
            {
                "choose": {
                    "weighted": {
                        "from": [
                            "str",
                            "con",
                            "cha"
                        ],
                        "weights": [
                            1,
                            1,
                            1
                        ]
                    }
                }
            }
            """,
            value: AbilityScoreIncrease(choice: .init(from: [.strength, .constitution, .charisma], amounts: [1, 1, 1])),
            encodedJson: """
            {
                "choose": {
                    "from": [
                        "str",
                        "con",
                        "cha"
                    ],
                    "count": 3
                }
            }
            """,
        )
    }

    @Test
    func `Choice described by text`() throws {
        try testCodable(
            json: """
            {
                "choose": {
                    "from": [
                        "str",
                        "dex",
                        "con",
                        "int",
                        "wis",
                        "cha"
                    ],
                    "entry": "Increase the chosen ability score by 1."
                }
            }
            """,
            value: AbilityScoreIncrease(choice: .init(
                from: Set(Ability.allCases),
                text: "Increase the chosen ability score by 1.",
            )),
        )
    }

    @Test
    func `Maximum score`() throws {
        try testCodable(
            json: """
            {
                "cha": 1,
                "max": 30
            }
            """,
            value: AbilityScoreIncrease([.charisma: 1], maximum: 30),
        )
    }

    @Test
    func `Hidden`() throws {
        try testCodable(
            json: """
            {
                "dex": 1,
                "hidden": true
            }
            """,
            value: AbilityScoreIncrease([.dexterity: 1], isHidden: true),
        )
    }

    @Test
    func `Unknown ability throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(AbilityScoreIncrease.self, from: Data(#"{"luck": 1}"#.utf8))
        }
    }
}
