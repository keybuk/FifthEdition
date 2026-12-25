//
//  Entry+Statblock+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryStatblockFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `statblock formats name that refers to the content`() {
        let statblock = Entry.Statblock(name: "Goblin", source: "MM", tag: .creature)
        let formatter: Entry.Statblock.FormatStyle = .statblock.locale(Self.locale)
        let formatted = formatter.format(statblock)
        #expect(formatted == "Goblin")

        let attributed = formatter.attributed.format(statblock)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.reference == .content(.creature, name: "Goblin", source: "MM"))
    }

    @Test
    func `statblock formats name of descriptive text with a note`() {
        let statblock = Entry.Statblock(name: "Goblin", source: "MM", tag: .creature, prop: .creatureFluff)
        let formatter: Entry.Statblock.FormatStyle = .statblock.locale(Self.locale)
        let formatted = formatter.format(statblock)
        #expect(formatted == "Goblin (Info)")

        let attributed = formatter.attributed.format(statblock)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.reference == .content(.creatureFluff, name: "Goblin", source: "MM"))
    }

    @Test(arguments: [nil, .itemFluff] as [Entity?])
    func `statblock formats display name in place of name`(prop: Entity?) {
        let statblock = Entry.Statblock(
            name: "Potions of Mana",
            source: "XYZ",
            tag: .item,
            prop: prop,
            displayName: "Potion of Mana",
        )
        #expect(statblock.formatted(.statblock.locale(Self.locale)) == "Potion of Mana")
    }

    @Test
    func `statblock formats abbreviation without a name`() {
        let statblock = Entry.Statblock(tag: .itemProperty, abbreviation: "F")
        #expect(statblock.formatted(.statblock.locale(Self.locale)) == "F")
    }

    @Test
    func `statblock formats nothing without a name or abbreviation`() {
        let statblock = Entry.Statblock(tag: .creature)
        #expect(statblock.formatted(.statblock.locale(Self.locale)) == "")
    }
}
