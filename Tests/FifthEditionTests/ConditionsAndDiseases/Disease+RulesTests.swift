//
//  Disease+RulesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DiseaseRulesCodableTests {
    @Test
    func `Rules with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Cackle Fever",
                "alias": [
                    "Shrieks"
                ],
                "source": "DMG",
                "page": 257,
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
                    "Cackle Fever|XPHB"
                ],
                "type": "Magical Contagion",
                "entries": [
                    "This disease targets humanoids, although gnomes are strangely immune."
                ],
                "hasFluff": true,
                "hasFluffImages": true
            }
            """,
            value: Disease.Rules(
                name: "Cackle Fever",
                alias: ["Shrieks"],
                entries: ["This disease targets humanoids, although gnomes are strangely immune."],
                source: "DMG",
                page: 257,
                otherSources: [.init("RMR", page: 62)],
                referenceSources: ["XGE"],
                reprintedAs: ["Cackle Fever|XPHB"],
                hasFluff: true,
                hasFluffImages: true,
                srd: .present,
                basicRules: .present,
                type: .magicalContagion,
            ),
        )
    }

    @Test
    func `Rules from the 2024 rules`() throws {
        try testCodable(
            json: """
            {
                "name": "Cackle Fever",
                "source": "XPHB",
                "page": 361,
                "srd52": true,
                "basicRules2024": true,
                "entries": [
                    "This disease targets humanoids, although gnomes are strangely immune."
                ]
            }
            """,
            value: Disease.Rules(
                name: "Cackle Fever",
                entries: ["This disease targets humanoids, although gnomes are strangely immune."],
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
            try JSONDecoder().decode(Disease.Rules.self, from: Data("""
            {
                "name": "Cackle Fever",
                "source": "DMG"
            }
            """.utf8))
        }
    }
}
