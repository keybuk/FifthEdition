//
//  Status+RulesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct StatusRulesCodableTests {
    @Test
    func `Rules with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Surprised",
                "alias": [
                    "Surprise"
                ],
                "source": "PHB",
                "page": 189,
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
                    "Surprised|XPHB"
                ],
                "entries": [
                    "A surprised creature can't move or take an action on its first turn of the combat."
                ],
                "hasFluff": true,
                "hasFluffImages": true
            }
            """,
            value: Status.Rules(
                name: "Surprised",
                alias: ["Surprise"],
                entries: ["A surprised creature can't move or take an action on its first turn of the combat."],
                source: "PHB",
                page: 189,
                otherSources: [.init("RMR", page: 62)],
                referenceSources: ["XGE"],
                reprintedAs: ["Surprised|XPHB"],
                hasFluff: true,
                hasFluffImages: true,
                srd: .present,
                basicRules: .present,
            ),
        )
    }

    @Test
    func `Rules from the 2024 rules`() throws {
        try testCodable(
            json: """
            {
                "name": "Surprised",
                "source": "XPHB",
                "page": 361,
                "srd52": true,
                "basicRules2024": true,
                "entries": [
                    "A surprised creature can't move or take an action on its first turn of the combat."
                ]
            }
            """,
            value: Status.Rules(
                name: "Surprised",
                entries: ["A surprised creature can't move or take an action on its first turn of the combat."],
                source: "XPHB",
                page: 361,
                srd52: .present,
                basicRules2024: .present,
            ),
        )
    }

    @Test
    func `Rules without entries throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Status.Rules.self, from: Data("""
            {
                "name": "Surprised",
                "source": "PHB"
            }
            """.utf8))
        }
    }
}
