//
//  Condition+RulesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ConditionRulesCodableTests {
    @Test
    func `Rules with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Blinded",
                "alias": [
                    "Blind"
                ],
                "source": "PHB",
                "page": 290,
                "srd": true,
                "basicRules": true,
                "otherSources": [
                    {
                        "source": "RMR",
                        "page": 62
                    }
                ],
                "referenceSources": [
                    "XGE"
                ],
                "reprintedAs": [
                    "Blinded|XPHB"
                ],
                "entries": [
                    "A blinded creature can't see and automatically fails checks that require sight."
                ],
                "color": "ff00ff",
                "hasFluff": true,
                "hasFluffImages": true
            }
            """,
            value: Condition.Rules(
                name: "Blinded",
                alias: ["Blind"],
                source: "PHB",
                page: 290,
                srd: .present,
                basicRules: .present,
                otherSources: [.init("RMR", page: 62)],
                referenceSources: ["XGE"],
                reprintedAs: ["Blinded|XPHB"],
                entries: ["A blinded creature can't see and automatically fails checks that require sight."],
                color: "ff00ff",
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }

    @Test
    func `Rules from the 2024 rules`() throws {
        try testCodable(
            json: """
            {
                "name": "Blinded",
                "source": "XPHB",
                "page": 361,
                "srd52": true,
                "basicRules2024": true,
                "entries": [
                    "A blinded creature can't see and automatically fails checks that require sight."
                ]
            }
            """,
            value: Condition.Rules(
                name: "Blinded",
                source: "XPHB",
                page: 361,
                srd52: .present,
                basicRules2024: .present,
                entries: ["A blinded creature can't see and automatically fails checks that require sight."],
            ),
        )
    }

    @Test
    func `Rules without entries throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Condition.Rules.self, from: Data("""
            {
                "name": "Blinded",
                "source": "PHB"
            }
            """.utf8))
        }
    }
}
