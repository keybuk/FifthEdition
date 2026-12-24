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
        Entry.inline(.init(entries: ["advantage against ", .integer(2), " {@b humanoids}"])),
        .inlineBlock(.init(entries: ["advantage against ", .integer(2), " {@b humanoids}"])),
    ])
    func `inline entries are joined`(entry: Entry) throws {
        let attributed = try #require(AttributedString(entry: entry, locale: Self.locale))
        #expect(String(attributed.characters) == "advantage against 2 humanoids")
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
        Entry.entries(.init(entries: ["advantage against humanoids"])),
        .inline(.init(entries: ["advantage against ", .entries(.init(entries: ["humanoids"]))])),
        .hr,
    ])
    func `entry that is not text returns nil`(entry: Entry) {
        #expect(AttributedString(entry: entry, locale: Self.locale) == nil)
    }
}
