//
//  Item+FocusTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemFocusCodableTests {
    @Test
    func `Focus for any spellcaster`() throws {
        try testCodable(
            json: """
            {
                "name": "Ruby of the War Mage",
                "source": "XGE",
                "focus": true
            }
            """,
            value: Item(name: "Ruby of the War Mage", source: "XGE", focus: .any),
        )
    }

    @Test
    func `Focus for some classes`() throws {
        try testCodable(
            json: """
            {
                "name": "Holy Symbol",
                "source": "PHB",
                "focus": [
                    "Cleric"
                ],
                "scfType": "holy"
            }
            """,
            value: Item(name: "Holy Symbol", source: "PHB", focus: .classes(["Cleric"]), focusType: .holySymbol),
        )
    }

    @Test
    func `Spell scroll`() throws {
        try testCodable(
            json: """
            {
                "name": "Spell Scroll (Cantrip)",
                "source": "DMG",
                "spellScrollLevel": 0,
                "attachedSpells": [
                    "light|phb"
                ]
            }
            """,
            value: Item(
                name: "Spell Scroll (Cantrip)",
                source: "DMG",
                attachedSpells: .init(spells: [.other: ["Light|PHB"]]),
                spellScrollLevel: 0,
            ),
        )
    }
}
