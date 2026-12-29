//
//  LootItem+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct LootItemCodableTests {
    @Test
    func `Item with the level of its spell`() throws {
        try testCodable(
            json: """
            {
                "min": 51,
                "max": 60,
                "item": "{@item Spell Scroll (Cantrip)}",
                "spellLevel": 0
            }
            """,
            value: LootItem(rolls: 51...60, item: "{@item Spell Scroll (Cantrip)}", spellLevel: 0),
        )
    }

    @Test
    func `Item with a table of its own`() throws {
        try testCodable(
            json: """
            {
                "min": 12,
                "max": 14,
                "item": "Figurine of Wondrous Power",
                "table": [
                    {
                        "min": 1,
                        "max": 8,
                        "item": "{@item Figurine of Wondrous Power, Ebony Fly}"
                    }
                ]
            }
            """,
            value: LootItem(
                rolls: 12...14,
                item: "Figurine of Wondrous Power",
                items: [.init(rolls: 1...8, item: "{@item Figurine of Wondrous Power, Ebony Fly}")],
            ),
        )
    }

    @Test
    func `Roll without a maximum is a single roll`() throws {
        let json = #"{"min": 2, "item": "{@item Figurine of Wondrous Power, Ebony Fly}"}"#
        let item = try JSONDecoder().decode(LootItem.self, from: Data(json.utf8))
        #expect(item == LootItem(rolls: 2...2, item: "{@item Figurine of Wondrous Power, Ebony Fly}"))
    }

    @Test(arguments: [
        (#"{"fromGroup": ["Potion of Resistance|DMG"]}"#, .groups(["Potion of Resistance|DMG"])),
        (#"{"fromGeneric": ["Mithral Armor|XDMG"]}"#, .variants(["Mithral Armor|XDMG"])),
        (#"{"fromItems": ["Ioun Stone, Protection|XDMG"]}"#, .items(["Ioun Stone, Protection|XDMG"])),
        (#"{"fromMatching": {"rarity": "very rare"}}"#, .matching(.init(rarity: .veryRare))),
        (#"{"fromMatching": {"tier": "minor"}}"#, .matching(.init(tier: .minor))),
    ] as [(String, LootItem.Choice)])
    func `Choice of items`(json: String, choice: LootItem.Choice) throws {
        try testCodable(
            json: #"{"min": 1, "max": 4, "choose": \#(json)}"#,
            value: LootItem(rolls: 1...4, choice: choice),
        )
    }

    @Test
    func `Items without a source are from the Dungeon Master's Guide`() throws {
        let json = #"{"fromGeneric": ["+1 Ammunition"]}"#
        let choice = try JSONDecoder().decode(LootItem.Choice.self, from: Data(json.utf8))
        #expect(choice == .variants(["+1 Ammunition|DMG"]))
    }

    @Test(arguments: ["{}", #"{"fromHat": ["Rabbit"]}"#, #"{"fromItems": [], "fromGroup": []}"#])
    func `Unknown choice throws`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(LootItem.Choice.self, from: Data(json.utf8))
        }
    }
}
