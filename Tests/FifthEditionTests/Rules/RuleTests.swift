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
                source: "DMG",
                page: 251,
                srd: .present,
                basicRules: .present,
                isLegacy: true,
                otherSources: ["ScreenDungeonKit"],
                additionalSources: [.init("PHB", page: 195)],
                referenceSources: ["XGE"],
                reprintedAs: ["Flanking|XDMG"],
                type: .optional,
                entryType: .section,
                entries: ["Flanking on hexes works similarly to how it does on squares."],
            ),
        )
    }

    @Test
    func `Unknown entry type throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Rule.self, from: Data("""
            {
                "name": "Flanking",
                "source": "DMG",
                "type": "SpideySense",
                "entries": []
            }
            """.utf8))
        }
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
                source: "XPHB",
                page: 362,
                srd52: .present,
                basicRules2024: .present,
                type: .core,
                entries: ["A creature is Bloodied while it has half its Hit Points or fewer remaining."],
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
                source: "DMG",
                type: type,
                entries: ["Flanking on hexes works similarly to how it does on squares."],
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
