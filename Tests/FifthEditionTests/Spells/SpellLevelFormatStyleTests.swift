//
//  SpellLevelFormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/19/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpellLevelFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        (1, "Level 1"),
        (3, "Level 3"),
        (9, "Level 9"),
    ])
    func `spellLevel() formats cardinal level`(level: Int, expected: String) {
        let formatter = SpellLevelFormatStyle().locale(Self.locale)
        let formatted = formatter.format(level)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(level)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.spellLevel == level)
    }

    @Test
    func `spellLevel() formats cantrip`() {
        let formatter = SpellLevelFormatStyle().locale(Self.locale)
        let formatted = formatter.format(0)
        #expect(formatted == "Cantrip")

        let attributed = formatter.attributed.format(0)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.spellLevel == 0)
    }

    @Test(arguments: [
        (0, "cantrip"),
        (3, "level 3"),
    ])
    func `spellLevel(case:) formats lowercased level`(level: Int, expected: String) {
        let formatter = SpellLevelFormatStyle(case: .lowercased).locale(Self.locale)
        #expect(formatter.format(level) == expected)
    }

    @Test(arguments: [
        (1, "1st-Level"),
        (2, "2nd-Level"),
        (3, "3rd-Level"),
        (4, "4th-Level"),
        (0, "Cantrip"),
    ])
    func `spellLevel(number:) formats ordinal level`(level: Int, expected: String) {
        let formatter = SpellLevelFormatStyle(number: .ordinal).locale(Self.locale)
        let formatted = formatter.format(level)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(level)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.spellLevel == level)
    }

    @Test(arguments: [
        (1, "1st-level"),
        (0, "cantrip"),
    ])
    func `spellLevel(case:number:) formats lowercased ordinal level`(level: Int, expected: String) {
        let formatter = SpellLevelFormatStyle(case: .lowercased, number: .ordinal).locale(Self.locale)
        #expect(formatter.format(level) == expected)
    }

    @Test
    func `spellLevel(case:number:) returns format style`() {
        #expect(3.formatted(.spellLevel().locale(Self.locale)) == "Level 3")
        #expect(3.formatted(.spellLevel(case: .lowercased, number: .ordinal).locale(Self.locale)) == "3rd-level")
    }
}
