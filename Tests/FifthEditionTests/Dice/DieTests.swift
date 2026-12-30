//
//  DieTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DieComparableTests {
    @Test(arguments: zip(Die.allCases, Die.allCases.dropFirst()))
    func `Die compares smaller by next`(a: Die, b: Die) {
        #expect(a < b)
    }

    static let ordered: [Die] = [
        .d1,
        .d2,
        .d3,
        .d4,
        .d6,
        .d8,
        .d10,
        .d12,
        .d20,
        .d100,
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: Die) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: Die),
        rhs: (offset: Int, element: Die),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: Die) {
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

struct DieDescriptionTests {
    @Test(arguments: Die.allCases)
    func `description returns sides`(die: Die) {
        #expect(String(describing: die) == "d\(die.sides)")
    }
}

struct DieFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: Die.allCases)
    func `die() formats die name with sides`(die: Die) {
        let formatter = Die.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(die)
        #expect(formatted == "d\(die.sides)")

        let attributed = formatter.attributed.format(die)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.die == die)
    }

    @Test
    func `die(case:) formats die name in uppercase`() {
        let formatted = Die.d8.formatted(.die(case: .uppercased).locale(Self.locale))
        #expect(formatted == "D8")

        let attributed = Die.d8.formatted(.die(case: .uppercased).attributed.locale(Self.locale))
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.die == .d8)
        #expect(attributed.roll == nil)
    }

    @Test
    func `die(case:roll:) sets roll`() {
        let roll: MarkupRoll = .dice(.dice(.dice(.d8)), name: nil)
        let attributed = Die.d8.formatted(.die(case: .uppercased, roll: roll).attributed.locale(Self.locale))
        #expect(String(attributed.characters) == "D8")
        #expect(attributed.roll == roll)
    }
}

struct DieInitTests {
    @Test(arguments: [1, 5, 6, 37, 100, 1000])
    func `init sets number of sides`(sides: Int) throws {
        let die = try #require(Die(sides: sides))
        #expect(die.sides == sides)
    }

    @Test(arguments: [0, -1, -6])
    func `init returns nil for fewer than one side`(sides: Int) {
        #expect(Die(sides: sides) == nil)
    }

    static let expectedSides: [(Die, Int)] = [
        (.d1, 1),
        (.d2, 2),
        (.d3, 3),
        (.d4, 4),
        (.d6, 6),
        (.d8, 8),
        (.d10, 10),
        (.d12, 12),
        (.d20, 20),
        (.d100, 100),
    ]

    @Test(arguments: expectedSides)
    func `constant has number of sides`(die: Die, sides: Int) {
        #expect(die.sides == sides)
    }
}

struct DieRollableTests {
    static let expectedAverages: [(Die, Int)] = [
        (.d1, 1),
        (.d2, 1),
        (.d3, 2),
        (.d4, 2),
        (.d6, 3),
        (.d8, 4),
        (.d12, 6),
        (.d20, 10),
        (.d100, 50),
    ]

    @Test(arguments: expectedAverages)
    func `average has expected values`(die: Die, average: Int) {
        #expect(die.average == average)
    }

    @Test(arguments: Die.allCases)
    func `range is 1 to number of sides`(die: Die) {
        #expect(die.range == 1...die.sides)
    }

    @Test(arguments: Die.allCases)
    func `roll()`(die: Die) {
        for _ in 0..<100 {
            #expect(die.range.contains(die.roll()))
        }
    }

    struct CheatingRandomNumberGenerator: RandomNumberGenerator {
        mutating func next() -> UInt64 {
            UInt64.max
        }
    }

    @Test(arguments: Die.allCases)
    func `roll(using:)`(die: Die) {
        var generator = CheatingRandomNumberGenerator()
        #expect(die.roll(using: &generator) == die.sides)
    }
}
