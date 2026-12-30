//
//  SpellListItem+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/30/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpellListItemCodableTests {
    @Test
    func `Spells`() throws {
        try testCodable(
            json: """
            ["Shape Water|XGE", "Fireball|PHB"]
            """,
            value: [SpellListItem.spell("Shape Water|XGE"), .spell("Fireball|PHB")],
        )
    }

    @Test
    func `Spell without a source is from the PHB`() throws {
        try testCodable(
            json: """
            ["Fireball"]
            """,
            value: [SpellListItem.spell("Fireball|PHB")],
            encodedJson: """
            ["Fireball|PHB"]
            """,
        )
    }

    @Test
    func `Spells of a class`() throws {
        try testCodable(
            json: """
            {
                "className": "Wizard",
                "classSource": "PHB"
            }
            """,
            value: SpellListItem.characterClass("Wizard|PHB"),
        )
    }

    @Test
    func `Spells of a group`() throws {
        try testCodable(
            json: """
            {
                "groupName": "Dunamancy",
                "groupSource": "EGW"
            }
            """,
            value: SpellListItem.group("Dunamancy|EGW"),
        )
    }

    @Test
    func `Spells of a group from one school`() throws {
        try testCodable(
            json: """
            {
                "groupName": "Dunamancy",
                "groupSource": "EGW",
                "spellSchools": ["T"]
            }
            """,
            value: SpellListItem.group("Dunamancy|EGW", schools: [.transmutation]),
        )
    }

    @Test
    func `Spells of a subclass`() throws {
        try testCodable(
            json: """
            {
                "className": "Druid",
                "classSource": "PHB",
                "subclassName": "Circle of the Land",
                "subclassShortName": "Land",
                "subclassSource": "PHB"
            }
            """,
            value: SpellListItem.subclass("Land|Druid", name: "Circle of the Land"),
        )
    }

    @Test
    func `Spells of a choice within a subclass`() throws {
        try testCodable(
            json: """
            {
                "className": "Druid",
                "classSource": "PHB",
                "subclassName": "Circle of the Land",
                "subclassShortName": "Land",
                "subclassSource": "PHB",
                "subSubclassName": "Arctic",
                "subSubclassSource": "PHB"
            }
            """,
            value: SpellListItem.subSubclass(
                "Arctic|PHB",
                subclass: "Land|Druid",
                subclassName: "Circle of the Land",
            ),
        )
    }
}
