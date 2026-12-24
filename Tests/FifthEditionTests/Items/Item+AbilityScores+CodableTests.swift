//
//  Item+AbilityScores+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ItemAbilityScoresCodableTests {
    @Test
    func `Scores`() throws {
        try testCodable(
            json: """
            {
                "static": {
                    "con": 19
                }
            }
            """,
            value: Item.AbilityScores(scores: [.constitution: 19]),
        )
    }

    @Test
    func `Increases`() throws {
        try testCodable(
            json: """
            {
                "wis": 2
            }
            """,
            value: Item.AbilityScores(increases: [.wisdom: 2]),
        )
    }

    @Test
    func `Choice`() throws {
        try testCodable(
            json: """
            {
                "choose": [
                    {
                        "from": [
                            "int",
                            "wis",
                            "cha"
                        ],
                        "count": 1,
                        "amount": 2
                    }
                ]
            }
            """,
            value: Item.AbilityScores(choice: .init(from: [.intelligence, .wisdom, .charisma], amount: 2)),
        )
    }

    @Test
    func `Choice that isn't in a list`() throws {
        let json = #"{"from": ["str", "dex"], "count": 1, "amount": 2}"#

        #expect(
            try JSONDecoder().decode(Item.AbilityScores.self, from: Data(json.utf8)) ==
                Item.AbilityScores(choice: .init(from: [.strength, .dexterity], amount: 2)),
        )
    }

    @Test
    func `Unknown ability`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Item.AbilityScores.self, from: Data(#"{"luck": 2}"#.utf8))
        }
    }
}
