//
//  Sense+RulesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SenseRulesCodableTests {
    @Test
    func `Rules with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Blindsight",
                "source": "PHB",
                "page": 183,
                "srd": true,
                "basicRules": true,
                "reprintedAs": [
                    "Blindsight|XPHB"
                ],
                "entries": [
                    "A creature with blindsight can perceive its surroundings without relying on sight."
                ]
            }
            """,
            value: Sense.Rules(
                name: "Blindsight",
                source: "PHB",
                page: 183,
                reprintedAs: ["Blindsight|XPHB"],
                entries: ["A creature with blindsight can perceive its surroundings without relying on sight."],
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
                "name": "Blindsight",
                "source": "XPHB",
                "page": 14,
                "srd52": true,
                "basicRules2024": true,
                "entries": [
                    "A creature with blindsight can perceive its surroundings without relying on sight."
                ]
            }
            """,
            value: Sense.Rules(
                name: "Blindsight",
                source: "XPHB",
                page: 14,
                entries: ["A creature with blindsight can perceive its surroundings without relying on sight."],
                srd52: .present,
                basicRules2024: .present,
            ),
        )
    }

    @Test
    func `Rules without entries throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Sense.Rules.self, from: Data("""
            {
                "name": "Blindsight",
                "source": "PHB"
            }
            """.utf8))
        }
    }
}
