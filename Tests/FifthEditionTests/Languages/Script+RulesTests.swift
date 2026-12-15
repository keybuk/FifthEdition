//
//  Script+RulesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ScriptRulesCodableTests {
    @Test
    func `Rules with fonts`() throws {
        try testCodable(
            json: """
            {
                "name": "Draconic",
                "source": "PHB",
                "fonts": [
                    "fonts/languages/PHB/Draconic/Iokharic.otf",
                    "fonts/languages/PHB/Draconic/Iokharic Bold.otf"
                ]
            }
            """,
            value: Script.Rules(
                name: "Draconic",
                source: "PHB",
                fonts: [
                    "fonts/languages/PHB/Draconic/Iokharic.otf",
                    "fonts/languages/PHB/Draconic/Iokharic Bold.otf",
                ],
            ),
        )
    }

    @Test
    func `Rules without fonts throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Script.Rules.self, from: Data("""
            {
                "name": "Draconic",
                "source": "PHB"
            }
            """.utf8))
        }
    }
}
