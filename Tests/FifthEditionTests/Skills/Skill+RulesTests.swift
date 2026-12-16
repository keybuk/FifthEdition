//
//  Skill+RulesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SkillRulesCodableTests {
    @Test
    func `Rules with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Acrobatics",
                "source": "PHB",
                "page": 176,
                "srd": true,
                "basicRules": true,
                "reprintedAs": [
                    "Acrobatics|XPHB"
                ],
                "ability": "dex",
                "entries": [
                    "Your Dexterity (Acrobatics) check covers staying on your feet."
                ]
            }
            """,
            value: Skill.Rules(
                name: "Acrobatics",
                source: "PHB",
                page: 176,
                srd: .present,
                basicRules: .present,
                reprintedAs: ["Acrobatics|XPHB"],
                ability: .dexterity,
                entries: ["Your Dexterity (Acrobatics) check covers staying on your feet."],
            ),
        )
    }

    @Test
    func `Rules from the 2024 rules`() throws {
        try testCodable(
            json: """
            {
                "name": "Acrobatics",
                "source": "XPHB",
                "page": 14,
                "srd52": true,
                "basicRules2024": true,
                "entries": [
                    "Your Dexterity (Acrobatics) check covers staying on your feet."
                ]
            }
            """,
            value: Skill.Rules(
                name: "Acrobatics",
                source: "XPHB",
                page: 14,
                srd52: .present,
                basicRules2024: .present,
                entries: ["Your Dexterity (Acrobatics) check covers staying on your feet."],
            ),
        )
    }

    @Test
    func `Rules without entries throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Skill.Rules.self, from: Data("""
            {
                "name": "Acrobatics",
                "source": "PHB"
            }
            """.utf8))
        }
    }
}
