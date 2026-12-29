//
//  Item+Classification+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ItemClassificationFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `Weapon`() {
        let formatted = Item.Classification(
            type: Sourced(.meleeWeapon),
            weaponCategory: .martial,
            baseItem: "longsword|phb",
        ).formatted()
        #expect(formatted == "Weapon (Longsword)")
    }

    @Test
    func `Subtype of a weapon`() {
        let formatted = Item.Classification(
            type: Sourced(.rangedWeapon),
            weaponCategory: .martial,
            kinds: [.firearm],
            age: .renaissance,
        ).formatted(.itemClassification(case: .sentence, part: .subtype))
        #expect(formatted == "Renaissance, martial weapon, ranged weapon, firearm")
    }

    @Test
    func `Armor`() {
        let formatted = Item.Classification(type: Sourced(.mediumArmor), baseItem: "breastplate|phb")
            .formatted(.itemClassification(case: .sentence))
        #expect(formatted == "Medium armor (breastplate)")
    }

    @Test
    func `Shield`() {
        let formatted = Item.Classification(type: Sourced(.shield)).formatted()
        #expect(formatted == "Armor (Shield)")
    }

    @Test
    func `Wondrous item`() {
        let formatted = Item.Classification(kinds: [.wondrous, .tattoo]).formatted()
        #expect(formatted == "Wondrous Item (Tattoo)")
    }

    @Test
    func `Staff`() {
        let formatted = Item.Classification(kinds: [.staff]).formatted()
        #expect(formatted == "Staff")
    }

    @Test
    func `Subtype of a staff`() {
        let formatted = Item.Classification(kinds: [.staff]).formatted(.itemClassification(part: .subtype))
        #expect(formatted == "Melee Weapon")
    }

    @Test
    func `Poison`() {
        let formatted = Item.Classification(kinds: [.poison], poisonTypes: [.inhaled, .ingested])
            .formatted(.itemClassification(case: .sentence).locale(Self.locale))
        #expect(formatted == "Poison (ingested or inhaled)")
    }

    @Test
    func `Ammunition is named once`() {
        let formatted = Item.Classification(type: Sourced(.ammunition), kinds: [.ammunition]).formatted()
        #expect(formatted == "Ammunition")
    }

    @Test
    func `Ammunition of a firearm`() {
        let formatted = Item.Classification(type: Sourced(.firearmAmmunition), kinds: [.ammunition]).formatted()
        #expect(formatted == "Ammunition")
    }

    @Test
    func `Item of no type`() {
        let formatted = Item.Classification(type: Sourced(.other)).formatted()
        #expect(formatted == "")
    }

    @Test
    func `Item that is two things`() {
        let formatted = Item.Classification(type: Sourced(.instrument), alternativeType: Sourced(.artisansTools))
            .formatted()
        #expect(formatted == "Instrument, Artisan's Tools")
    }
}
