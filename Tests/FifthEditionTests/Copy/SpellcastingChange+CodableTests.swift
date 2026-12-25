//
//  SpellcastingChange+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpellcastingChangeCodableTests {
    @Test
    func `Codes adding spells`() throws {
        try testCodable(json: """
        {"mode": "addSpells", "will": ["{@spell darkness}"], "daily": {"1e": ["{@spell fear}"]}}
        """, value: SpellcastingChange.append([
            .will: [.always: ["{@spell darkness}"]],
            .daily: [.uses(1, each: true): ["{@spell fear}"]],
        ]))
    }

    @Test
    func `Codes removing spells`() throws {
        try testCodable(json: """
        {"mode": "removeSpells", "will": ["{@spell light}"], "spells": {"3": ["{@spell fly}"]}}
        """, value: SpellcastingChange.remove([
            .will: [.always: ["{@spell light}"]],
            .spells: [.slots(level: 3...3, slots: 0): ["{@spell fly}"]],
        ]))
    }

    @Test
    func `Codes replacing spells`() throws {
        try testCodable(json: """
        {
            "mode": "replaceSpells",
            "spells": {"3": [{"replace": "{@spell fly}", "with": ["{@spell sending}"]}]},
            "daily": {"1e": [{"replace": "{@spell call lightning}", "with": ["{@spell lightning bolt}"]}]}
        }
        """, value: SpellcastingChange.replace([
            .spells: [.slots(level: 3...3, slots: 0): [SpellReplacement("{@spell fly}", with: ["{@spell sending}"])]],
            .daily: [.uses(1, each: true): [
                SpellReplacement("{@spell call lightning}", with: ["{@spell lightning bolt}"]),
            ]],
        ]))
    }

    @Test
    func `Codes text changes`() throws {
        try testCodable(json: """
        {"mode": "scalarAddDc", "scalar": -2}
        """, value: SpellcastingChange.text(.addToDC(-2)))
    }

    @Test
    func `Unknown mode throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(SpellcastingChange.self, from: Data("""
            {"mode": "appendArr", "items": []}
            """.utf8))
        }
    }
}
