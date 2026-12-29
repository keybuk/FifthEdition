//
//  MagicVariants+ItemsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct MagicVariantsItemsTests {
    private static let baseItems = [
        Item(name: "Longsword", source: "XPHB", classification: .init(kinds: [.weapon])),
        Item(name: "Shield", source: "XPHB", classification: .init(kinds: [.armor])),
        Item(name: "Shortsword", source: "XPHB", classification: .init(kinds: [.weapon])),
    ]

    private static let flaming = MagicVariant(
        requirements: [.init(kinds: [.weapon])],
        namePrefix: "Flaming ",
        inherited: Item(name: "Flaming Weapon", source: "XDMG", lootTables: ["Arcana - Rare|XDMG"]),
    )

    private static let plusOne = MagicVariant(
        requirements: [.init(kinds: [.armor]), .init(kinds: [.weapon])],
        namePrefix: "+1 ",
        inherited: Item(name: "+1 Item", source: "XDMG"),
    )

    @Test
    func `Items with the magic of each variant`() {
        let magicVariants: MagicVariants = [Self.flaming, Self.plusOne]

        #expect(magicVariants.items(from: Self.baseItems).map(\.name) == [
            "Flaming Longsword",
            "Flaming Shortsword",
            "+1 Longsword",
            "+1 Shield",
            "+1 Shortsword",
        ])
    }

    @Test
    func `Items are in the tables of treasure that name them`() {
        let magicVariants = MagicVariants([Self.flaming, Self.plusOne], lootTables: [
            "+1 Shield|XDMG": ["Armaments - Rare|XDMG"],
            "Flaming Longsword|XDMG": ["Armaments - Rare|XDMG"],
        ])

        #expect(magicVariants.items(from: Self.baseItems).map(\.lootTables) == [
            ["Arcana - Rare|XDMG", "Armaments - Rare|XDMG"],
            ["Arcana - Rare|XDMG"],
            [],
            ["Armaments - Rare|XDMG"],
            [],
        ])
    }

    @Test
    func `No items without mundane ones`() {
        let magicVariants: MagicVariants = [Self.flaming]

        #expect(magicVariants.items(from: []) == [])
    }
}
