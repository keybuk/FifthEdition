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
                "color": "ff00ff",
                "hasFluff": true,
                "hasFluffImages": true
            }
            """,
            value: Disease.Rules(
                name: "Cackle Fever",
                alias: ["Shrieks"],
                source: "DMG",
                page: 257,
                srd: .present,
                basicRules: .present,
                otherSources: [.init("RMR", page: 62)],
                referenceSources: ["XGE"],
                reprintedAs: ["Cackle Fever|XPHB"],
                type: .magicalContagion,
                entries: ["This disease targets humanoids, although gnomes are strangely immune."],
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
                source: "XPHB",
                page: 361,
                srd52: .present,
                basicRules2024: .present,
                entries: ["This disease targets humanoids, although gnomes are strangely immune."],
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
