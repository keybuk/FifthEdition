//
//  SpellcastingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpellcastingCastingComparableTests {
    static let ordered: [Spellcasting.Casting] = [
        .always,
        .recharge(6...6),
        .recharge(5...6),
        .uses(3, each: true),
        .uses(3),
        .uses(1, each: true),
        .uses(1),
        .slots(level: 0...0, slots: 0),
        .slots(level: 1...1, slots: 4),
        .slots(level: 2...2, slots: 3),
        .slots(level: 1...5, slots: 2),
        .slots(level: 5...5, slots: 1),
        .slots(level: 5...5, slots: 2),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: Spellcasting.Casting) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: Spellcasting.Casting),
        rhs: (offset: Int, element: Spellcasting.Casting),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: Spellcasting.Casting) {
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

struct SpellcastingCastingFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [(Spellcasting.List, Spellcasting.Casting, String)] = [
        (.constant, .always, "Constant"),
        (.will, .always, "At will"),
        (.ritual, .always, "Rituals"),
        (.recharge, .recharge(5...6), "Recharge 5\u{2013}6"),
        (.recharge, .recharge(6...6), "Recharge 6"),
        (.legendary, .uses(1), "1 legendary action"),
        (.legendary, .uses(2), "2 legendary actions"),
        (.charges, .uses(1), "1 charge"),
        (.charges, .uses(3), "3 charges"),
        (.charges, .uses(2, each: true), "2 charges each"),
        (.rest, .uses(1), "1/rest"),
        (.longRest, .uses(2), "2/long rest"),
        (.daily, .uses(3), "3/day"),
        (.daily, .uses(3, each: true), "3/day each"),
        (.weekly, .uses(1), "1/week"),
        (.monthly, .uses(1), "1/month"),
        (.yearly, .uses(1, each: true), "1/year each"),
        (.spells, .slots(level: 0...0, slots: 0), "Cantrips (at will)"),
        (.spells, .slots(level: 1...1, slots: 4), "1st level (4 slots)"),
        (.spells, .slots(level: 2...2, slots: 1), "2nd level (1 slot)"),
        (.spells, .slots(level: 3...3, slots: 0), "3rd level (at will)"),
        (.spells, .slots(level: 1...5, slots: 2), "1st-5th level (2 5th-level slots)"),
        (.spells, .slots(level: 1...3, slots: 1), "1st-3rd level (1 3rd-level slot)"),
    ]

    @Test(arguments: expectedValues)
    func `casting(in:) formats heading`(list: Spellcasting.List, casting: Spellcasting.Casting, expected: String) {
        let formatter = Spellcasting.Casting.FormatStyle(list: list).locale(Self.locale)
        let formatted = formatter.format(casting)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(casting)
        #expect(String(attributed.characters) == formatted)
    }

    @Test
    func `casting(in:) returns format style for list`() {
        let formatted = Spellcasting.Casting.uses(3, each: true).formatted(.casting(in: .daily).locale(Self.locale))
        #expect(formatted == "3/day each")
    }
}

struct SpellcastingListComparableTests {
    static let ordered: [Spellcasting.List] = [
        .constant,
        .will,
        .recharge,
        .legendary,
        .charges,
        .rest,
        .longRest,
        .daily,
        .weekly,
        .monthly,
        .yearly,
        .ritual,
        .spells,
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: Spellcasting.List) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: Spellcasting.List),
        rhs: (offset: Int, element: Spellcasting.List),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: Spellcasting.List) {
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

struct SpellcastingTests {
    @Test
    func `Subscript returns the spells in a list`() {
        let spellcasting = Spellcasting("Spellcasting", spells: [.will: [.always: ["{@spell mage hand}"]]])
        #expect(spellcasting[.will] == [.always: ["{@spell mage hand}"]])
        #expect(spellcasting[.daily] == nil)
    }
}
