//
//  Action+RulesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ActionRulesCodableTests {
    @Test
    func `Rules with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Disarm",
                "source": "DMG",
                "page": 271,
                "srd": true,
                "basicRules": true,
                "reprintedAs": [
                    "Disarm|XDMG"
                ],
                "fromVariant": "action options|dmg",
                "time": [
                    {
                        "number": 1,
                        "unit": "action"
                    },
                    {
                        "number": 1,
                        "unit": "reaction"
                    }
                ],
                "seeAlsoAction": [
                    "attack|phb",
                    "shove aside|dmg"
                ],
                "entries": [
                    "A creature can use a weapon attack to knock an item from a target's grasp."
                ]
            }
            """,
            value: Action.Rules(
                name: "Disarm",
                source: "DMG",
                page: 271,
                srd: .present,
                basicRules: .present,
                reprintedAs: ["Disarm|XDMG"],
                optionalRule: "Action Options|DMG",
                seeAlso: ["Attack|PHB", "Shove Aside|DMG"],
                time: [ActivationTime(.action, number: 1), ActivationTime(.reaction, number: 1)],
                entries: ["A creature can use a weapon attack to knock an item from a target's grasp."],
            ),
        )
    }

    @Test
    func `Rules from the 2024 rules`() throws {
        try testCodable(
            json: """
            {
                "name": "End Concentration",
                "source": "XPHB",
                "page": 363,
                "srd52": true,
                "basicRules2024": true,
                "time": [
                    "Free"
                ],
                "entries": [
                    "You can end Concentration at any time."
                ]
            }
            """,
            value: Action.Rules(
                name: "End Concentration",
                source: "XPHB",
                page: 363,
                srd52: .present,
                basicRules2024: .present,
                time: [ActivationTime(.free)],
                entries: ["You can end Concentration at any time."],
            ),
        )
    }

    @Test
    func `Optional rule without a source is from the 2014 Dungeon Master's Guide`() throws {
        let rules = try JSONDecoder().decode(Action.Rules.self, from: Data("""
        {
            "name": "Disarm",
            "source": "DMG",
            "fromVariant": "Action Options",
            "entries": []
        }
        """.utf8))
        #expect(rules.optionalRule == "Action Options|DMG")
        #expect(rules.optionalRule?.name == "Action Options")
    }

    @Test
    func `Other action without a source is from the 2014 Player's Handbook`() throws {
        let rules = try JSONDecoder().decode(Action.Rules.self, from: Data("""
        {
            "name": "Shove",
            "source": "PHB",
            "seeAlsoAction": ["attack", "shove aside|dmg"],
            "entries": []
        }
        """.utf8))
        #expect(rules.seeAlso == ["Attack|PHB", "Shove Aside|DMG"])
    }

    @Test
    func `Rules without entries throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Action.Rules.self, from: Data("""
            {
                "name": "Dash",
                "source": "PHB"
            }
            """.utf8))
        }
    }
}
