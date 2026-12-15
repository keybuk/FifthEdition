//
//  RuleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct RuleCodableTests {
    @Test
    func `Rule with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Flanking",
                "source": "DMG",
                "page": 251,
                "srd": true,
                "basicRules": true,
                "ruleType": "O",
                "type": "section",
                "legacy": true,
                "additionalSources": [
                    {
                        "source": "PHB",
                        "page": 195
                    }
                ],
                "otherSources": [
                    {
                        "source": "ScreenDungeonKit"
                    }
                ],
                "referenceSources": [
                    "XGE"
                ],
                "reprintedAs": [
                    "Flanking|XDMG"
                ],
                "entries": [
                    "Flanking on hexes works similarly to how it does on squares."
                ]
            }
            """,
            value: Rule(
                name: "Flanking",
                entryType: "section",
                entries: ["Flanking on hexes works similarly to how it does on squares."],
                source: "DMG",
                page: 251,
                type: .optional,
                isLegacy: true,
                additionalSources: [.init("PHB", page: 195)],
                otherSources: ["ScreenDungeonKit"],
                referenceSources: ["XGE"],
                reprintedAs: ["Flanking|XDMG"],
                srd: .present,
                basicRules: .present,
            ),
        )
    }

    @Test
    func `Rule from the 2024 rules`() throws {
        try testCodable(
            json: """
            {
                "name": "Bloodied",
                "source": "XPHB",
                "page": 362,
                "srd52": true,
                "basicRules2024": true,
                "ruleType": "C",
                "entries": [
                    "A creature is Bloodied while it has half its Hit Points or fewer remaining."
                ]
            }
            """,
            value: Rule(
                name: "Bloodied",
                entries: ["A creature is Bloodied while it has half its Hit Points or fewer remaining."],
                source: "XPHB",
                page: 362,
                type: .core,
                srd52: .present,
                basicRules2024: .present,
            ),
        )
    }

    @Test(arguments: zip(["C", "O", "V", "VO", "VV"], Rule.RuleType.allCases))
    func `Rule type`(json: String, type: Rule.RuleType) throws {
        try testCodable(
            json: """
            {
                "name": "Flanking",
                "source": "DMG",
                "ruleType": "\(json)",
                "entries": [
                    "Flanking on hexes works similarly to how it does on squares."
                ]
            }
            """,
            value: Rule(
                name: "Flanking",
                entries: ["Flanking on hexes works similarly to how it does on squares."],
                source: "DMG",
                type: type,
            ),
        )
    }

    @Test
    func `Rule without entries throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Rule.self, from: Data("""
            {
                "name": "Flanking",
                "source": "DMG"
            }
            """.utf8))
        }
    }
}
