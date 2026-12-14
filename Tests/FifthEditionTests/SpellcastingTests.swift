//
//  SpellcastingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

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
