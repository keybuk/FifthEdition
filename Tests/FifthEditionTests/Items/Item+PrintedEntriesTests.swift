//
//  Item+PrintedEntriesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ItemPrintedEntriesTests {
    private static let baseItems = BaseItems(
        properties: [
            .init(name: "Finesse", source: "PHB", property: .finesse, entries: ["Old finesse."]),
            .init(name: "Finesse", source: "XPHB", property: .finesse, entries: ["New finesse."]),
        ],
        types: [.init(name: "Range", source: "XPHB", type: .rangedWeapon, entries: ["It has a range."])],
        typeAdditions: [.init(
            name: "Range",
            source: "HB",
            appliesTo: Sourced(.rangedWeapon, source: "XPHB"),
            entries: ["Take care."],
        )],
        entries: [
            .init(
                name: "Ring of Resistance",
                source: "DMG",
                entries: ["You resist {{item.resist}}.", "{{item.detail1}}!"],
            ),
            .init(
                name: "Ring of Resistance",
                source: "XDMG",
                entries: ["{{getFullImmRes item.resist}} {{item.detail2}}"],
            ),
        ],
        masteries: [.init(name: "Vex", source: "XPHB", entries: ["It vexes."])],
    )

    private static let locale = Locale(identifier: "en_US")

    @Test
    func `Rules follow the description`() {
        let item = Item(
            name: "Dart",
            source: "XPHB",
            classification: .init(type: Sourced(.rangedWeapon, source: "XPHB")),
            properties: .init(values: [Sourced(.finesse, source: "XPHB")]),
            masteries: [Sourced(.vex, source: "XPHB")],
            entries: ["It is small."],
        )
        #expect(item.printedEntries(using: Self.baseItems, locale: Self.locale) == [
            "It is small.",
            "It has a range.",
            "New finesse.",
            .entries(.init(name: "Mastery: Vex", entries: ["It vexes."])),
            "Take care.",
        ])
        #expect(item.printedEntries(locale: Self.locale) == ["It is small."])
    }

    @Test
    func `Armor with drawbacks`() {
        let item = Item(
            name: "Plate",
            source: "PHB",
            reprintedAs: ["Plate|XPHB"],
            armor: .init(armorClass: 18, category: .heavy, hasStealthDisadvantage: true, strength: 15),
        )
        let strength: Entry = "If the wearer has a Strength score lower than 15, their speed is reduced by 10 feet."
        #expect(item.printedEntries(locale: Self.locale) == [
            "The wearer has disadvantage on Dexterity ({@skill Stealth}) checks.",
            strength,
        ])
        #expect(item.printedEntries(edition: .modern, locale: Self.locale) == [
            "The wearer has {@variantrule Disadvantage|XPHB} on Dexterity ({@skill Stealth|XPHB}) checks.",
            strength,
        ])
    }

    @Test
    func `Strength slows only the wearer of heavy armor`() {
        let item = Item(name: "Big Smashy", source: "HB", armor: .init(strength: 18))
        #expect(item.printedEntries(locale: Self.locale) == [])
    }

    @Test
    func `Group of items`() {
        var item = Item(name: "Ring", source: "DMG", items: ["Ring of Cold|DMG"])
        #expect(item.printedEntries(locale: Self.locale) == [
            "Multiple variations of this item exist, as listed below:",
            .list(.init(items: [.string("{@item \(UID("Ring of Cold", source: "DMG").string)}")])),
        ])

        item.hidesItems = true
        #expect(item.printedEntries(locale: Self.locale) == [])
    }

    @Test
    func `Values of the item are filled in`() {
        var item = Item(
            name: "+1 Arrow",
            source: "DMG",
            classification: .init(baseItem: "Arrow|PHB"),
            damage: .init(roll: .dice(.d6), type: .piercing),
            bonuses: [.armorClass: -1, .weapons: 1],
            entries: [
                "{=baseName/at} {=baseName/l}, or {=baseName/a} {=baseName}.",
                "A {=bonusWeapon} bonus to {=dmgType} damage, and {=bonusAc} to AC.",
                "A {=bonusSpellAttack} bonus.",
            ],
        )
        #expect(item.printedEntries(locale: Self.locale) == [
            "An arrow, or an Arrow.",
            "A +1 bonus to piercing damage, and -1 to AC.",
            "A {=bonusSpellAttack} bonus.",
        ])

        item.classification?.baseItem = "Longsword|PHB"
        #expect(item.printedEntries(locale: Self.locale).first == "A longsword, or a Longsword.")
    }

    @Test
    func `Values of the item in the locale of the reader`() {
        let item = Item(
            name: "Cursed Shield",
            source: "HB",
            bonuses: [.armorClass: -1],
            entries: ["A {=bonusAc} penalty."],
        )
        #expect(item.printedEntries(locale: Locale(identifier: "sv_SE")) == ["A \u{2212}1 penalty."])
    }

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
        #expect(item.printedEntries(using: Self.baseItems, locale: Self.locale) == [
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
        #expect(item.printedEntries(using: Self.baseItems, locale: Self.locale) == ["cold gem"])
    }

    @Test(arguments: [("en_US", "cold and fire"), ("sv_SE", "cold och fire"), ("de_DE", "cold und fire")])
    func `Shared text in the locale of the reader`(identifier: String, resistances: String) {
        let item = Item(
            name: "Ring",
            source: "HB",
            damageResistances: [.damage(.cold), .damage(.fire)],
            entries: ["{#itemEntry Ring of Resistance|XDMG}"],
            hasReferences: true,
            secondaryDetail: "gem",
        )
        let locale = Locale(identifier: identifier)
        #expect(item.printedEntries(using: Self.baseItems, locale: locale) == [.string("\(resistances) gem")])
    }

    @Test
    func `Shared text that isn't known is left as it is`() {
        let item = Item(
            name: "Ring",
            source: "HB",
            entries: ["{#itemEntry Ring of Doom|HB}"],
            hasReferences: true,
        )
        #expect(item.printedEntries(using: Self.baseItems, locale: Self.locale) == item.entries)
        #expect(item.printedEntries(locale: Self.locale) == item.entries)
    }

    @Test
    func `Rules with values of the item`() {
        let baseItems = BaseItems(
            properties: [.init(
                name: "Reach",
                source: "HB",
                property: .reach,
                entries: [
                    "Adds {{item.reach}} feet, for {{item.customProperties.elemental}} damage.",
                    "{{item.strength}}!",
                ],
            )],
            types: [.init(name: "Tool", source: "HB", type: .tool, entries: ["Does {{item.dmg1}} damage."])],
        )
        let item = Item(
            name: "Lash",
            source: "HB",
            classification: .init(type: Sourced(.tool, source: "HB")),
            damage: .init(roll: 2 * .d4),
            properties: .init(values: [Sourced(.reach, source: "HB")]),
            reach: 20,
            customProperties: ["elemental": "{@damage 1d6} fire"],
        )
        #expect(item.printedEntries(using: baseItems, locale: Self.locale) == [
            "Does 2d4 damage.",
            "Adds 20 feet, for {@damage 1d6} fire damage.",
            "!",
        ])
    }
}
