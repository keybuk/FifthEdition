//
//  Item+WeaponDamage+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemWeaponDamageFormatStyleTests {
    @Test
    func `Damage`() {
        let formatted = Item.WeaponDamage(roll: .dice(.d8), type: .slashing).formatted()
        #expect(formatted == "1d8 Slashing")
    }

    @Test
    func `Damage in lowercase`() {
        let formatted = Item.WeaponDamage(roll: .dice(.d8), type: .slashing)
            .formatted(.weaponDamage(case: .lowercased))
        #expect(formatted == "1d8 slashing")
    }

    @Test
    func `Damage of no type`() {
        let formatted = Item.WeaponDamage(roll: .dice(.d6, count: 2)).formatted()
        #expect(formatted == "2d6")
    }

    @Test
    func `Type of damage without a roll`() {
        let formatted = Item.WeaponDamage(type: .fire).formatted()
        #expect(formatted == "Fire")
    }
}
