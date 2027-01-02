//
//  Item+Armor+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemArmorFormatStyleTests {
    @Test
    func `Light armor`() {
        let formatted = Item.Armor(armorClass: 11, category: .light).formatted()
        #expect(formatted == "11 + Dex modifier")
    }

    @Test
    func `Medium armor`() {
        let formatted = Item.Armor(armorClass: 14, category: .medium).formatted()
        #expect(formatted == "14 + Dex modifier (max 2)")
    }

    @Test
    func `Heavy armor`() {
        let formatted = Item.Armor(armorClass: 18, category: .heavy).formatted()
        #expect(formatted == "18")
    }

    @Test
    func `Shield`() {
        let formatted = Item.Armor(armorClass: 2, category: .shield).formatted()
        #expect(formatted == "+2")
    }

    @Test
    func `Armor described in text`() {
        let formatted = Item.Armor(special: "11 + DEX + WIS if not wearing armor", category: .light).formatted()
        #expect(formatted == "11 + DEX + WIS if not wearing armor")
    }

    @Test
    func `Armor with more text`() {
        let formatted = Item.Armor(armorClass: 2, special: "or +3 against arrows", category: .shield).formatted()
        #expect(formatted == "+2, or +3 against arrows")
    }
}
