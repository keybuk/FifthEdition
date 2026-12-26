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
    func `Group of items`() {
        var item = Item(name: "Ring", source: "DMG", items: ["Ring of Cold|DMG"])
        #expect(item.printedEntries(locale: Self.locale) == [
            "Multiple variations of this item exist, as listed below:",
            .list(.init(items: [.string("{@item \(UID("Ring of Cold", source: "DMG").string)}")])),
        ])

        item.hidesItems = true
        #expect(item.printedEntries(locale: Self.locale) == [])
    }
}
