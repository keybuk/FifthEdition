//
//  SpellSchool+SubschoolTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/19/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpellSubschoolCodableTests {
    @Test(arguments: SpellSchool.Subschool.allCases)
    func `Subschool is encoded as rawValue`(subschool: SpellSchool.Subschool) throws {
        try testCodable(
            json: """
            "\(subschool.rawValue)"
            """,
            value: subschool,
        )
    }

    @Test
    func `Unknown subschool is encoded as rawValue`() throws {
        try testCodable(
            json: """
            "ChronoMancy"
            """,
            value: SpellSchool.Subschool(rawValue: "ChronoMancy"),
        )
    }
}

struct SpellSubschoolComparableTests {
    static let ordered: [SpellSchool.Subschool] = [
        SpellSchool.Subschool(rawValue: "ChronoMancy"),
        SpellSchool.Subschool(rawValue: "chronomancy"),
        .contaminated,
        SpellSchool.Subschool(rawValue: "Void"),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: SpellSchool.Subschool) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: SpellSchool.Subschool),
        rhs: (offset: Int, element: SpellSchool.Subschool),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: SpellSchool.Subschool) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }

    @Test
    func `Sorting gives the same order regardless of initial order`() {
        #expect(Self.ordered.reversed().sorted() == Self.ordered)
    }
}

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

    @Test(arguments: SpellSchool.Subschool.FormatStyle.Case.allCases)
    func `spellSubschool(case:) formats unknown name as written`(case: SpellSchool.Subschool.FormatStyle.Case) {
        let subschool = SpellSchool.Subschool(rawValue: "ChronoMancy")

        let formatter = SpellSchool.Subschool.FormatStyle(case: `case`).locale(Self.locale)
        let formatted = formatter.format(subschool)
        #expect(formatted == "ChronoMancy")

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
    func `spellSubschools() formats subschools in alphabetical order`() {
        let subschools: Set<SpellSchool.Subschool> = [
            SpellSchool.Subschool(rawValue: "Void"),
            .contaminated,
            SpellSchool.Subschool(rawValue: "ChronoMancy"),
        ]
        let formatter = SpellSchool.Subschool.ListFormatStyle<Set<SpellSchool.Subschool>>().locale(Self.locale)
        #expect(formatter.format(subschools) == "ChronoMancy, Contaminated, Void")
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

struct SpellSubschoolRawRepresentableTests {
    @Test
    func `init(rawValue:) sets known case`() {
        #expect(SpellSchool.Subschool(rawValue: "contaminated") == .contaminated)
    }

    @Test
    func `rawValue has expected value`() {
        #expect(SpellSchool.Subschool.contaminated.rawValue == "contaminated")
    }

    @Test
    func `rawValue has expected value for unknown case`() {
        let subschool = SpellSchool.Subschool(rawValue: "ChronoMancy")
        #expect(subschool.rawValue == "ChronoMancy")
    }
}
