//
//  Prerequisite+Spell+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct PrerequisiteSpellCodableTests {
    @Test
    func `Cantrip`() throws {
        try testCodable(
            json: """
            "eldritch blast|phb#c"
            """,
            value: Prerequisite.Spell.cantrip("Eldritch Blast|PHB"),
        )
    }

    @Test
    func `Spell or curse`() throws {
        try testCodable(
            json: """
            "hex|phb#x"
            """,
            value: Prerequisite.Spell.curse("Hex|PHB"),
        )
    }

    @Test
    func `Spell`() throws {
        try testCodable(
            json: """
            "hunger of hadar|xphb"
            """,
            value: Prerequisite.Spell.spell("Hunger of Hadar|XPHB"),
        )
    }

    @Test
    func `Spell matching a filter`() throws {
        try testCodable(
            json: """
            {
                "choose": "level=0|class=Warlock",
                "entry": "a Warlock Cantrip That Deals Damage",
                "entrySummary": "Warlock Cantrip That Deals Damage"
            }
            """,
            value: Prerequisite.Spell.matching(
                filter: "level=0|class=Warlock",
                text: "a Warlock Cantrip That Deals Damage",
                summary: "Warlock Cantrip That Deals Damage",
            ),
        )
    }

    @Test
    func `Source defaults to the Player's Handbook`() throws {
        try testCodable(
            json: """
            "eldritch blast#c"
            """,
            value: Prerequisite.Spell.cantrip("Eldritch Blast|PHB"),
            encodedJson: """
            "eldritch blast|phb#c"
            """,
        )
    }

    @Test
    func `Unknown kind of spell throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Prerequisite.Spell.self, from: Data(#""fireball#z""#.utf8))
        }
    }
}
