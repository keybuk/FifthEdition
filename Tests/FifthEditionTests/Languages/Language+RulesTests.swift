//
//  Language+RulesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct LanguageRulesCodableTests {
    @Test
    func `Rules with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Draconic",
                "source": "PHB",
                "page": 123,
                "srd": true,
                "basicRules": true,
                "legacy": true,
                "additionalSources": [
                    {
                        "source": "PHB",
                        "page": 32
                    }
                ],
                "otherSources": [
                    {
                        "source": "ToD",
                        "page": 185
                    }
                ],
                "referenceSources": [
                    "XGE"
                ],
                "reprintedAs": [
                    "Draconic|XPHB"
                ],
                "type": "exotic",
                "typicalSpeakers": [
                    "{@filter dragons|bestiary|type=dragon}",
                    "{@race dragonborn}"
                ],
                "origin": "Dragons",
                "script": "Draconic",
                "dialects": [
                    "High Draconic",
                    "Low Draconic"
                ],
                "fonts": [
                    "fonts/languages/PHB/Draconic/Iokharic.otf"
                ],
                "entries": [
                    "Draconic is thought to be one of the oldest languages."
                ],
                "hasFluff": true,
                "hasFluffImages": true
            }
            """,
            value: Language.Rules(
                name: "Draconic",
                entries: ["Draconic is thought to be one of the oldest languages."],
                source: "PHB",
                page: 123,
                isLegacy: true,
                otherSources: [.init("ToD", page: 185)],
                referenceSources: ["XGE"],
                reprintedAs: ["Draconic|XPHB"],
                typicalSpeakers: ["{@filter dragons|bestiary|type=dragon}", "{@race dragonborn}"],
                origin: "Dragons",
                script: Script("Draconic"),
                type: .exotic,
                additionalSources: [.init("PHB", page: 32)],
                dialects: ["High Draconic", "Low Draconic"],
                fonts: ["fonts/languages/PHB/Draconic/Iokharic.otf"],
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
                "name": "Draconic",
                "source": "XPHB",
                "page": 37,
                "srd52": true,
                "basicRules2024": true,
                "type": "standard",
                "origin": "Dragons",
                "script": "Draconic"
            }
            """,
            value: Language.Rules(
                name: "Draconic",
                source: "XPHB",
                page: 37,
                origin: "Dragons",
                script: Script("Draconic"),
                type: .standard,
                srd52: .present,
                basicRules2024: .present,
            ),
        )
    }

    @Test(arguments: Language.LanguageType.allCases)
    func `Language type`(type: Language.LanguageType) throws {
        try testCodable(
            json: """
            {
                "name": "Draconic",
                "source": "PHB",
                "type": "\(type.rawValue)"
            }
            """,
            value: Language.Rules(
                name: "Draconic",
                source: "PHB",
                type: type,
            ),
        )
    }

    @Test
    func `Rules without source throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Language.Rules.self, from: Data("""
            {
                "name": "Draconic"
            }
            """.utf8))
        }
    }
}
