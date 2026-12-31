//
//  MagicVariant+ItemTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct MagicVariantItemTests {
    private static let longsword = Item(
        name: "Longsword",
        source: "PHB",
        page: 149,
        srd: .present,
        reprintedAs: ["Longsword|XPHB"],
        edition: .legacy,
        rarity: Rarity.none,
        classification: .init(type: Sourced(.meleeWeapon), kinds: [.sword, .weapon]),
        cost: .copper(1500),
        weight: .pounds(3),
        damage: .init(roll: .dice(.d8), type: .slashing),
        entries: ["It is long."],
    )

    private static let plate = Item(
        name: "Plate Armor",
        source: "XPHB",
        edition: .modern,
        classification: .init(type: Sourced(.heavyArmor, source: "XPHB"), kinds: [.armor]),
        cost: .copper(150_000),
        weight: .pounds(65),
        armor: .init(armorClass: 18, category: .heavy, hasStealthDisadvantage: true, strength: 15),
        damageResistances: [.damage(.fire), .damage(.cold)],
    )

    @Test
    func `Item with the magic`() {
        let variant = MagicVariant(
            requirements: [.init(kinds: [.weapon])],
            namePrefix: "+1 ",
            costChange: .adding(50000),
            addedProperties: [Sourced(.evolvingItem, source: "AU")],
            inherited: Item(
                name: "+1 Weapon",
                source: "DMG",
                page: 213,
                edition: .legacy,
                rarity: .uncommon,
                attunement: .init(requirement: .anyone),
                bonuses: [.weapons: 1],
                entries: ["{=baseName/at} {=baseName/l} has a {=bonusWeapon} bonus to {=dmgType} damage."],
                hasFluffImages: true,
            ),
        )

        #expect(variant.item(from: Self.longsword) == Item(
            name: "+1 Longsword",
            source: "DMG",
            page: 213,
            edition: .legacy,
            magicVariant: "+1 Weapon|DMG",
            rarity: .uncommon,
            classification: .init(type: Sourced(.meleeWeapon), kinds: [.sword, .weapon], baseItem: "Longsword|PHB"),
            attunement: .init(requirement: .anyone),
            cost: .copper(51500),
            weight: .pounds(3),
            damage: .init(roll: .dice(.d8), type: .slashing),
            properties: .init(values: [Sourced(.evolvingItem, source: "AU")]),
            bonuses: [.weapons: 1],
            entries: [
                "{=baseName/at} {=baseName/l} has a {=bonusWeapon} bonus to {=dmgType} damage.",
                "It is long.",
            ],
            hasFluffImages: true,
        ))
    }

    @Test
    func `Armor with the magic`() {
        let variant = MagicVariant(
            requirements: [.init(kinds: [.armor])],
            nameSuffix: " Barding",
            nameRemoved: " Armor",
            costChange: .multiplying(4),
            weightChange: .multiplying(2),
            removesStealthDisadvantage: true,
            removesStrengthRequirement: true,
            isBarding: true,
            inherited: Item(
                name: "Barding",
                source: "HB",
                classification: .init(type: Sourced(.tackAndHarness)),
                damageImmunities: [.damage(.fire)],
            ),
        )

        #expect(variant.item(from: Self.plate) == Item(
            name: "Plate Barding",
            source: "HB",
            edition: .modern,
            magicVariant: "Barding|HB",
            classification: .init(type: Sourced(.tackAndHarness), kinds: [.armor], baseItem: "Plate Armor|XPHB"),
            cost: .copper(600_000),
            weight: .pounds(130),
            armor: .init(armorClass: 18, category: .heavy),
            damageResistances: [.damage(.cold)],
            damageImmunities: [.damage(.fire)],
        ))
    }

    @Test
    func `Custom properties of the item and the magic`() {
        var item = Self.longsword
        item.customProperties = ["Maker": "Nobody"]
        var variant = MagicVariant(
            requirements: [.init()],
            inherited: Item(name: "Magic", source: "HB", edition: .legacy),
        )
        #expect(variant.item(from: item)?.customProperties == ["Maker": "Nobody"])

        variant.inherited.customProperties = ["Forged": true]
        #expect(variant.item(from: item)?.customProperties == ["Forged": true])
    }

    @Test
    func `Item that can't have the magic`() {
        let magic = Item(name: "Magic", source: "HB")
        var bundle = Self.longsword
        bundle.contents = [.init(.item("Longsword|PHB"), quantity: 20)]

        #expect(MagicVariant(requirements: [.init(kinds: [.axe])], inherited: magic).item(from: Self.longsword) == nil)
        #expect(MagicVariant(
            requirements: [.init(kinds: [.weapon])],
            exclusions: [.init(names: ["Longsword"])],
            inherited: magic,
        ).item(from: Self.longsword) == nil)
        #expect(MagicVariant(requirements: [.init()], inherited: magic).item(from: bundle) == nil)
    }

    @Test(arguments: [
        (nil, nil, true),
        (nil, .legacy, true),
        (nil, .modern, true),
        (.legacy, nil, false),
        (.legacy, .legacy, true),
        (.legacy, .modern, false),
        (.modern, nil, true),
        (.modern, .legacy, false),
        (.modern, .modern, true),
    ] as [(Edition?, Edition?, Bool)])
    func `Editions of the item and the magic`(itemEdition: Edition?, edition: Edition?, applies: Bool) {
        let variant = MagicVariant(
            requirements: [.init()],
            inherited: Item(name: "Magic", source: "HB", edition: edition),
        )
        #expect(variant.applies(to: Item(name: "Rock", source: "HB", edition: itemEdition)) == applies)
    }

    @Test
    func `Edition inferred from the source doesn't change which items the magic applies to`() {
        let editions: SourceEditions = ["PHB": .legacy, "XPHB": .modern, "XGE": .legacy]
        let variant = MagicVariant(requirements: [.init()], inherited: Item(name: "Magic", source: "XGE"))
            .inferringEdition(from: editions)
        #expect(variant.edition == .legacy)

        let modern = Item(name: "Rock", source: "XPHB", edition: .modern)
        #expect(variant.item(from: modern)?.edition == .modern)
        let legacy = Item(name: "Rock", source: "PHB", edition: .legacy)
        #expect(variant.item(from: legacy) == nil)
        let inferred = Item(name: "Rock", source: "XPHB").inferringEdition(from: editions)
        #expect(variant.item(from: inferred)?.edition == .legacy)
    }

    @Test
    func `Magic as an item of its own`() {
        var variant = MagicVariant(
            type: Sourced(.genericVariant, source: "DMG"),
            requirements: [.init()],
            inherited: Item(
                name: "+1 Weapon",
                source: "DMG",
                bonuses: [.weapons: 1],
                entries: ["A {=bonusWeapon} bonus."],
            ),
        )
        #expect(variant.item == Item(
            name: "+1 Weapon",
            source: "DMG",
            classification: .init(type: Sourced(.genericVariant, source: "DMG")),
            bonuses: [.weapons: 1],
            entries: ["A {=bonusWeapon} bonus."],
        ))

        variant.entries = ["It is magic."]
        #expect(variant.item.entries == ["It is magic."])
    }
}
