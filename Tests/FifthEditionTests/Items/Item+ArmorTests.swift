//
//  Item+ArmorTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ItemArmorCodableTests {
    @Test
    func `Armor of an item`() throws {
        try testCodable(
            json: """
            {
                "name": "Plate",
                "source": "PHB",
                "type": "HA",
                "ac": 18,
                "strength": "15",
                "stealth": true
            }
            """,
            value: Item(
                name: "Plate",
                source: "PHB",
                classification: .init(type: Sourced(.heavyArmor)),
                armor: .init(armorClass: 18, category: .heavy, hasStealthDisadvantage: true, strength: 15),
            ),
        )
    }

    @Test
    func `Armor with no maximum for Dexterity`() throws {
        try testCodable(
            json: """
            {
                "name": "Serpent Scale Armor",
                "source": "CM",
                "type": "MA",
                "ac": 14,
                "dexterityMax": null
            }
            """,
            value: Item(
                name: "Serpent Scale Armor",
                source: "CM",
                classification: .init(type: Sourced(.mediumArmor)),
                armor: .init(armorClass: 14, category: .medium, dexterity: .unlimited),
            ),
        )
    }

    @Test
    func `Armor with a maximum for Dexterity`() throws {
        try testCodable(
            json: """
            {
                "name": "Stiff Leather",
                "source": "HB",
                "type": "LA",
                "ac": 12,
                "dexterityMax": 3
            }
            """,
            value: Item(
                name: "Stiff Leather",
                source: "HB",
                classification: .init(type: Sourced(.lightArmor)),
                armor: .init(armorClass: 12, category: .light, dexterity: .maximum(3)),
            ),
        )
    }

    @Test
    func `Armor that the type of the item says nothing about`() throws {
        try testCodable(
            json: """
            {
                "name": "Plate Barding",
                "source": "PHB",
                "type": "TAH",
                "ac": 18,
                "_armorCategory": "heavy"
            }
            """,
            value: Item(
                name: "Plate Barding",
                source: "PHB",
                classification: .init(type: Sourced(.tackAndHarness)),
                armor: .init(armorClass: 18, category: .heavy),
            ),
        )
    }

    @Test
    func `Armor described in text`() throws {
        try testCodable(
            json: """
            {
                "name": "Banded Mail",
                "source": "HB",
                "type": "HA",
                "strength": "13",
                "acSpecial": "Half of the damage"
            }
            """,
            value: Item(
                name: "Banded Mail",
                source: "HB",
                classification: .init(type: Sourced(.heavyArmor)),
                armor: .init(special: "Half of the damage", category: .heavy, strength: 13),
            ),
        )
    }

    @Test
    func `Weapon that needs Strength`() throws {
        try testCodable(
            json: """
            {
                "name": "Big Smashy",
                "source": "HB",
                "type": "M",
                "strength": "18"
            }
            """,
            value: Item(
                name: "Big Smashy",
                source: "HB",
                classification: .init(type: Sourced(.meleeWeapon)),
                armor: .init(strength: 18),
            ),
        )
    }

    @Test
    func `Armor that nothing is said about`() throws {
        try testCodable(
            json: """
            {
                "name": "Plate",
                "source": "HB",
                "type": "HA"
            }
            """,
            value: Item(
                name: "Plate",
                source: "HB",
                classification: .init(type: Sourced(.heavyArmor)),
            ),
        )
    }

    @Test
    func `Strength that isn't a number`() {
        let json = """
        {
            "name": "Plate",
            "source": "PHB",
            "ac": 18,
            "strength": "a lot"
        }
        """

        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Item.self, from: Data(json.utf8))
        }
    }
}

struct ItemArmorDexterityBonusTests {
    @Test(arguments: [
        (.light, .unlimited),
        (.medium, .maximum(2)),
        (.heavy, .nothing),
        (.shield, .nothing),
    ] as [(ArmorCategory, Item.Armor.DexterityBonus)])
    func `Usual bonus for a category`(category: ArmorCategory, bonus: Item.Armor.DexterityBonus) {
        #expect(Item.Armor(armorClass: 12, category: category).dexterityBonus == bonus)
    }

    @Test
    func `Bonus that is given`() {
        let armor = Item.Armor(armorClass: 14, category: .medium, dexterity: .unlimited)

        #expect(armor.dexterityBonus == .unlimited)
    }
}

struct ItemArmorGivesArmorClassTests {
    @Test
    func `Number`() {
        #expect(Item.Armor(armorClass: 12).givesArmorClass)
    }

    @Test
    func `Text`() {
        #expect(Item.Armor(special: "Half of the damage").givesArmorClass)
    }

    @Test
    func `Neither`() {
        #expect(!Item.Armor(strength: 18).givesArmorClass)
    }
}
