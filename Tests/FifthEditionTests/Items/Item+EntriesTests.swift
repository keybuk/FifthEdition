//
//  Item+EntriesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemEntriesTests {
    private static let itemEntries = [
        ItemEntry(
            name: "Ring of Resistance",
            source: "DMG",
            entries: ["You resist {{item.resist}}.", "{{item.detail1}}!"],
        ),
        ItemEntry(
            name: "Ring of Resistance",
            source: "XDMG",
            entries: ["{{getFullImmRes item.resist}} {{item.detail2}}"],
        ),
    ]

    @Test
    func `Shared text takes the place of its name`() {
        let item = Item(
            name: "Ring",
            source: "HB",
            damageResistances: [.damage(.cold)],
            entries: ["First.", "{#itemEntry Ring of Resistance}", "Last."],
            hasReferences: true,
            primaryDetail: "Blue",
        )
        #expect(item.resolvingEntries(using: Self.itemEntries).entries == [
            "First.",
            "You resist cold.",
            "Blue!",
            "Last.",
        ])
    }

    @Test
    func `Shared text from another source`() {
        let item = Item(
            name: "Ring",
            source: "HB",
            damageResistances: [.damage(.cold)],
            entries: ["{#itemEntry Ring of Resistance|XDMG}"],
            hasReferences: true,
            secondaryDetail: "gem",
        )
        #expect(item.resolvingEntries(using: Self.itemEntries).entries == ["cold gem"])
    }

    @Test
    func `Several resistances are listed in English`() {
        let item = Item(
            name: "Ring",
            source: "HB",
            damageResistances: [.damage(.fire), .damage(.cold)],
            entries: ["{#itemEntry Ring of Resistance|XDMG}"],
            hasReferences: true,
            secondaryDetail: "gems",
        )
        #expect(item.resolvingEntries(using: Self.itemEntries).entries == ["cold and fire gems"])
    }

    @Test
    func `Shared text that isn't known is left as it is`() {
        let item = Item(
            name: "Ring",
            source: "HB",
            entries: ["{#itemEntry Ring of Doom|HB}"],
            hasReferences: true,
        )
        #expect(item.resolvingEntries(using: Self.itemEntries) == item)
    }
}
