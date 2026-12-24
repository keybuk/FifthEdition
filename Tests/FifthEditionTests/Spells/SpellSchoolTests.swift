//
//  SpellSchoolTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpellSchoolFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: SpellSchool.allCases)
    func `spellSchool() formats capitalized name`(school: SpellSchool) {
        let formatter = SpellSchool.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(school)
        #expect(formatted == school.rawValue.capitalized(with: Self.locale))

        let attributed = formatter.attributed.format(school)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.spellSchool == school)
    }

    @Test(arguments: SpellSchool.allCases)
    func `spellSchool() capitalizes name in English for other locales`(school: SpellSchool) {
        let formatter = SpellSchool.FormatStyle().locale(Locale(identifier: "tr_TR"))
        let formatted = formatter.format(school)
        #expect(formatted == school.rawValue.capitalized)

        let attributed = formatter.attributed.format(school)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.spellSchool == school)
    }

    @Test(arguments: SpellSchool.allCases)
    func `spellSchool(case:) formats lowercased name`(school: SpellSchool) {
        let formatter = SpellSchool.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(school)
        #expect(formatted == school.rawValue)

        let attributed = formatter.attributed.format(school)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.spellSchool == school)
    }

    @Test(arguments: SpellSchool.FormatStyle.Case.allCases)
    func `spellSchool(case:) formats unknown name as written`(case: SpellSchool.FormatStyle.Case) {
        let school = SpellSchool(rawValue: "HexCraft")

        let formatter = SpellSchool.FormatStyle(case: `case`).locale(Self.locale)
        let formatted = formatter.format(school)
        #expect(formatted == "HexCraft")

        let attributed = formatter.attributed.format(school)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.spellSchool == school)
    }

    @Test
    func `spellSchool(case:) returns format style`() {
        #expect(SpellSchool.evocation.formatted(.spellSchool()) == "Evocation")
        #expect(SpellSchool.evocation.formatted(.spellSchool(case: .lowercased)) == "evocation")
    }
}

struct SpellSchoolRawRepresentableTests {
    static let expectedValues: [(SpellSchool, String)] = [
        (.abjuration, "abjuration"),
        (.conjuration, "conjuration"),
        (.divination, "divination"),
        (.enchantment, "enchantment"),
        (.evocation, "evocation"),
        (.illusion, "illusion"),
        (.necromancy, "necromancy"),
        (.transmutation, "transmutation"),
        (.psionic, "psionic"),
    ]

    @Test(arguments: expectedValues)
    func `init(rawValue:) sets known case`(school: SpellSchool, rawValue: String) {
        #expect(SpellSchool(rawValue: rawValue) == school)
    }

    @Test(arguments: expectedValues)
    func `rawValue has expected value`(school: SpellSchool, rawValue: String) {
        #expect(school.rawValue == rawValue)
    }

    @Test
    func `rawValue has expected value for unknown case`() {
        let school = SpellSchool(rawValue: "HexCraft")
        #expect(school.rawValue == "HexCraft")
    }
}
