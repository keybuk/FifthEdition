//
//  AttributedString+EntryTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct AttributedStringEntryTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `string is its text`() throws {
        let attributed = try #require(AttributedString(entry: "advantage against humanoids", locale: Self.locale))
        #expect(String(attributed.characters) == "advantage against humanoids")
    }

    @Test
    func `string has its markup parsed`() throws {
        let entry: Entry = "You have proficiency in {@skill Stealth|XPHB}."
        let attributed = try #require(AttributedString(entry: entry, locale: Self.locale))
        #expect(String(attributed.characters) == "You have proficiency in Stealth.")

        let range = try #require(attributed.range(of: "Stealth"))
        #expect(attributed[range].reference == .content(.skill, name: "Stealth", source: "XPHB"))
    }

    @Test
    func `integer is its digits without grouping`() throws {
        let attributed = try #require(AttributedString(entry: .integer(1200), locale: Self.locale))
        #expect(String(attributed.characters) == "1200")
    }

    @Test(arguments: [
        (Entry.bonus(.init(value: 2)), "+2"),
        (.bonusSpeed(.init(value: 10)), "+10 ft."),
        (.bonusSpeed(.init(value: 0)), "—"),
    ])
    func `bonus is formatted for what it is added to`(entry: Entry, expected: String) throws {
        let attributed = try #require(AttributedString(entry: entry, locale: Self.locale))
        #expect(String(attributed.characters) == expected)
    }

    @Test(arguments: [nil, "Bardic Inspiration"])
    func `dice that can be rolled have the roll attribute`(name: String?) throws {
        let entry: Entry = .dice(.init(name: name, toRoll: .dice(.d6), rollable: true))
        let attributed = try #require(AttributedString(entry: entry, locale: Self.locale))
        #expect(String(attributed.characters) == "1d6")
        #expect(attributed.roll == .dice(.dice(.dice(.d6)), name: name))
    }

    @Test(arguments: [nil, false])
    func `dice that can't be rolled have no roll attribute`(rollable: Bool?) throws {
        let entry: Entry = .dice(.init(toRoll: 2 * .d6 + 3, rollable: rollable))
        let attributed = try #require(AttributedString(entry: entry, locale: Self.locale))
        #expect(String(attributed.characters) == "2d6 + 3")
        #expect(attributed.runs.allSatisfy { $0.roll == nil })
    }

    @Test
    func `dice without any rolls are empty`() throws {
        let attributed = try #require(AttributedString(entry: .dice(.init(rollable: true)), locale: Self.locale))
        #expect(attributed.characters.isEmpty)
    }

    @Test
    func `link to an external URL has the link attribute`() throws {
        let url = try #require(URL(string: "https://www.dndbeyond.com/"))
        let link: Entry = .link(.init(entry: "D&D {@b Beyond}", href: .external(url)))
        let entry: Entry = .inline(.init(entries: ["See ", link]))
        let attributed = try #require(AttributedString(entry: entry, locale: Self.locale))
        #expect(String(attributed.characters) == "See D&D Beyond")

        let see = try #require(attributed.range(of: "See "))
        #expect(attributed[see].link == nil)
        let range = try #require(attributed.range(of: "D&D Beyond"))
        #expect(attributed[range].link == url)
    }

    @Test
    func `link to a page has the reference attribute`() throws {
        let entry: Entry = .link(.init(
            entry: "Point Buy Calculator",
            href: .internal(.init(path: "statgen.html", hash: "pointbuy")),
        ))
        let attributed = try #require(AttributedString(entry: entry, locale: Self.locale))
        #expect(String(attributed.characters) == "Point Buy Calculator")
        #expect(attributed.reference == .page(path: "statgen.html", hash: "pointbuy"))
        #expect(attributed.link == nil)
    }

    @Test(arguments: [
        Entry.inline(.init(entries: ["advantage against ", .integer(2), " {@b humanoids}"])),
        .inlineBlock(.init(entries: ["advantage against ", .integer(2), " {@b humanoids}"])),
    ])
    func `inline entries are joined`(entry: Entry) throws {
        let attributed = try #require(AttributedString(entry: entry, locale: Self.locale))
        #expect(String(attributed.characters) == "advantage against 2 humanoids")
    }

    @Test
    func `inline entries may be bonuses`() throws {
        let entry: Entry = .inline(.init(entries: ["{@b Speed} ", .bonusSpeed(.init(value: 10))]))
        let attributed = try #require(AttributedString(entry: entry, locale: Self.locale))
        #expect(String(attributed.characters) == "Speed +10 ft.")
    }

    @Test
    func `attack is one line`() throws {
        let entry: Entry = .attack(.init(
            attackType: .ranged,
            attackEntries: ["{@hit 6} to hit, one target."],
            hitEntries: ["16 ({@damage 3d10}) piercing damage."],
        ))
        let attributed = try #require(AttributedString(entry: entry, locale: Self.locale))
        #expect(String(attributed.characters)
            == "Ranged Weapon Attack: +6 to hit, one target. Hit: 16 (3d10) piercing damage.")
    }

    @Test(arguments: [
        (1.0, "1 large egg"),
        (1.5, "2 large eggs"),
        (6, "6 large eggs"),
    ])
    func `ingredient has its amounts filled in`(amount: Double, expected: String) throws {
        let entry: Entry = .ingredient(.init(
            entry: "{=amount1/c} large {@unit {=amount1/c}|egg|eggs}",
            amounts: [1: amount],
        ))
        let attributed = try #require(AttributedString(entry: entry, locale: Self.locale))
        #expect(String(attributed.characters) == expected)
        #expect(attributed.runs.first?.variable == "amount1/c")
    }

    @Test
    func `ingredient chooses the unit whatever the locale`() throws {
        let entry: Entry = .ingredient(.init(
            entry: "{=amount1/v} {@unit {=amount1/v}|egg|eggs}",
            amounts: [1: 1000.5],
        ))
        let attributed = try #require(AttributedString(entry: entry, locale: Locale(identifier: "de_DE")))
        #expect(String(attributed.characters) == "1.000½ eggs")
    }

    @Test
    func `ingredient without the amount is as written`() throws {
        let entry: Entry = .ingredient(.init(entry: "{=amount1/v} cups flour, {=amount2} eggs", amounts: [1: 2]))
        let attributed = try #require(AttributedString(entry: entry, locale: Self.locale))
        #expect(String(attributed.characters) == "2 cups flour, {=amount2} eggs")
    }

    @Test(arguments: [
        Entry.entries(.init(entries: ["advantage against humanoids"])),
        .ingredient(.init(entry: .hr)),
        .inline(.init(entries: ["advantage against ", .entries(.init(entries: ["humanoids"]))])),
        .abilityDc(.init(name: "Spell", attributes: [.charisma])),
        .abilityAttackMod(.init(name: "Spell", attributes: [.charisma])),
        .abilityGeneric(.init(name: "Miles per hour", entry: "Speed ÷ 10")),
        .hr,
    ])
    func `entry that is not text returns nil`(entry: Entry) {
        #expect(AttributedString(entry: entry, locale: Self.locale) == nil)
    }
}
