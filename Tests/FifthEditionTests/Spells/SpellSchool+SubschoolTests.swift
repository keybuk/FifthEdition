//
//  SpellSchool+SubschoolTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/19/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpellSubschoolFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: SpellSchool.Subschool.allCases)
    func `spellSubschool() formats capitalized name`(subschool: SpellSchool.Subschool) {
        let formatter = SpellSchool.Subschool.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(subschool)
        #expect(formatted == subschool.rawValue.capitalized(with: Self.locale))

        let attributed = formatter.attributed.format(subschool)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.spellSubschool == subschool)
    }

    @Test(arguments: SpellSchool.Subschool.allCases)
    func `spellSubschool() capitalizes name in English for other locales`(subschool: SpellSchool.Subschool) {
        let formatter = SpellSchool.Subschool.FormatStyle().locale(Locale(identifier: "tr_TR"))
        let formatted = formatter.format(subschool)
        #expect(formatted == subschool.rawValue.capitalized)

        let attributed = formatter.attributed.format(subschool)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.spellSubschool == subschool)
    }

    @Test(arguments: SpellSchool.Subschool.allCases)
    func `spellSubschool(case:) formats lowercased name`(subschool: SpellSchool.Subschool) {
        let formatter = SpellSchool.Subschool.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(subschool)
        #expect(formatted == subschool.rawValue)

        let attributed = formatter.attributed.format(subschool)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.spellSubschool == subschool)
    }

    @Test
    func `spellSubschool(case:) returns format style`() {
        #expect(SpellSchool.Subschool.contaminated.formatted(.spellSubschool()) == "Contaminated")
        #expect(SpellSchool.Subschool.contaminated.formatted(.spellSubschool(case: .lowercased)) == "contaminated")
    }
}

struct SpellSubschoolListFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `spellSubschools() formats subschools`() throws {
        let subschools: Set<SpellSchool.Subschool> = [.contaminated]
        let formatter = SpellSchool.Subschool.ListFormatStyle<Set<SpellSchool.Subschool>>().locale(Self.locale)
        let formatted = formatter.format(subschools)
        #expect(formatted == "Contaminated")

        let attributed = formatter.attributed.format(subschools)
        #expect(String(attributed.characters) == formatted)

        let range = try #require(attributed.range(of: "Contaminated"))
        #expect(attributed[range].spellSubschool == .contaminated)
    }

    @Test
    func `spellSubschools() formats no subschools`() {
        let subschools: [SpellSchool.Subschool] = []
        let formatter = SpellSchool.Subschool.ListFormatStyle<[SpellSchool.Subschool]>().locale(Self.locale)
        #expect(formatter.format(subschools) == "")
    }

    @Test
    func `spellSubschools(memberStyle:) returns format style`() {
        let subschools: Set<SpellSchool.Subschool> = [.contaminated]
        #expect(subschools.formatted(.spellSubschools().locale(Self.locale)) == "Contaminated")
        #expect(subschools.formatted(.spellSubschools(memberStyle: .spellSubschool(case: .lowercased))
                .locale(Self.locale)) == "contaminated")
    }
}
