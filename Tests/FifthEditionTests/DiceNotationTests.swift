//
//  DiceNotationTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/25.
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

struct DiceComparableTests {
    static let ordered: [Dice] = [
        .die(.d8, count: -2),
        .die(.d6, count: -1),
        .die(.d8, count: -1),
        .modifier(-1),
        .modifier(0),
        .die(.d1),
        .modifier(1),
        .die(.d4),
        .modifier(4),
        .die(.d3, count: 2),
        .die(.d6),
        .die(.d4, count: 2),
        .die(.d8),
        .die(.d6, count: 2),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: Dice) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: Dice),
        rhs: (offset: Int, element: Dice),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: Dice) {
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

struct DiceDescriptionTests {
    @Test
    func `description returns count and die`() {
        let dice = Dice.die(.d6, count: 4)
        #expect(String(describing: dice) == "4d6")
    }

    @Test
    func `description returns negative count and die`() {
        let dice = Dice.die(.d6, count: -4)
        #expect(String(describing: dice) == "-4d6")
    }

    @Test
    func `description returns positive modifier without sign`() {
        let dice = Dice.modifier(10)
        #expect(String(describing: dice) == "10")
    }

    @Test
    func `description reutrns negative modifier with sign`() {
        let dice = Dice.modifier(-10)
        #expect(String(describing: dice) == "-10")
    }
}

struct DiceFormatStringTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `dice() formats count and die`() throws {
        let dice = Dice.die(.d6, count: 4)

        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == "4d6")

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)

        let range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)
    }

    @Test
    func `dice() formats negative count and die`() throws {
        let dice = Dice.die(.d6, count: -4)

        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == "-4d6")

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)

        let range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)
    }

    @Test
    func `dice() formats positive modifier`() {
        let dice = Dice.modifier(10)

        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == "10")

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)
    }

    @Test
    func `dice() formats negative modifier`() {
        let dice = Dice.modifier(-10)

        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == "-10")

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)
    }
}

struct DiceRollableTests {
    @Test(arguments: Die.allCases)
    func `average of single dice have expected values`(die: Die) {
        #expect(Dice.die(die, count: 1).average == die.average)
    }

    @Test(arguments: Die.allCases)
    func `average of two dice have expected values`(die: Die) {
        #expect(Dice.die(die, count: 2).average == die.sides + 1)
    }

    @Test(arguments: Die.allCases)
    func `average of negative dice have expected values`(die: Die) {
        #expect(Dice.die(die, count: -2).average == -(die.sides + 1))
    }

    @Test
    func `average of negative single die rounds towards zero`() {
        #expect(Dice.die(.d6, count: -1).average == -3)
    }

    @Test(arguments: Die.allCases)
    func `range of single dice have expected values`(die: Die) {
        #expect(Dice.die(die, count: 1).range == die.range)
    }

    @Test(arguments: Die.allCases)
    func `range of two dice have expected values`(die: Die) {
        #expect(Dice.die(die, count: 2).range == 2...(die.sides * 2))
    }

    @Test(arguments: Die.allCases)
    func `range of negative dice have expected values`(die: Die) {
        #expect(Dice.die(die, count: -2).range == (-die.sides * 2) ... -2)
    }

    @Test(arguments: Die.allCases)
    func `roll()`(die: Die) {
        for _ in 0..<100 {
            let dice = Dice.die(die, count: .random(in: 1...20))
            #expect(dice.range.contains(dice.roll()))
        }
    }

    @Test(arguments: Die.allCases)
    func `roll() with negative count`(die: Die) {
        for _ in 0..<100 {
            let dice = Dice.die(die, count: .random(in: -20 ... -1))
            #expect(dice.range.contains(dice.roll()))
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
        #expect(Dice.die(die, count: 2).roll(using: &generator) == die.sides * 2)
    }

    @Test(arguments: Die.allCases)
    func `roll(using:) with negative count`(die: Die) {
        var generator = CheatingRandomNumberGenerator()
        #expect(Dice.die(die, count: -2).roll(using: &generator) == -die.sides * 2)
    }

    @Test
    func `roll(using:) with modifier`() {
        var generator = CheatingRandomNumberGenerator()
        #expect(Dice.modifier(4).roll(using: &generator) == 4)
    }

    struct WheatonRandomNumberGenerator: RandomNumberGenerator {
        mutating func next() -> UInt64 {
            1
        }
    }

    @Test(arguments: Die.allCases)
    func `roll(using:) rolls each die`(die: Die) {
        var generator = WheatonRandomNumberGenerator()
        #expect(Dice.die(die, count: 20).roll(using: &generator) == 20)
    }

    @Test(arguments: Die.allCases)
    func `roll(using:) rolls each die with negative count`(die: Die) {
        var generator = WheatonRandomNumberGenerator()
        #expect(Dice.die(die, count: -20).roll(using: &generator) == -20)
    }
}

struct DiceNotationCodableTests {
    @Test
    func `DiceNotation encoded format is string`() throws {
        try testCodable(
            json: """
            "4d6 + 10"
            """,
            value: DiceNotation(.d6, count: 4, modifier: 10),
        )
    }

    @Test
    func `DiceNotation encoded format has no grouping`() throws {
        try testCodable(
            json: """
            "1000d6 + 1000"
            """,
            value: DiceNotation(.d6, count: 1000, modifier: 1000),
        )
    }

    @Test
    func `DiceNotation throws error when formula not parseable`() {
        let json = """
        "coin toss"
        """
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(DiceNotation.self, from: #require(json.data(using: .utf8)))
        }
    }
}

struct DiceNotationComparableTests {
    static let ordered: [DiceNotation] = [
        [],
        [.modifier(1)],
        [.die(.d4)],
        [.die(.d4), .die(.d4)],
        [.die(.d4), .modifier(4)],
        [.die(.d4), .modifier(5)],
        [.die(.d6)],
        [.die(.d6), .modifier(1)],
        [.die(.d4, count: 2)],
        [.die(.d8)],
        [.die(.d6, count: 2)],
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: DiceNotation) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: DiceNotation),
        rhs: (offset: Int, element: DiceNotation),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: DiceNotation) {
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

struct DiceNotationDescriptionTests {
    @Test
    func `description returns die only`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
        ])
        #expect(String(describing: diceNotation) == "4d6")
    }

    @Test
    func `description returns die of negative count only`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: -4),
        ])
        #expect(String(describing: diceNotation) == "-4d6")
    }

    @Test
    func `description returns modifier only`() {
        let diceNotation = DiceNotation([
            .modifier(10),
        ])
        #expect(String(describing: diceNotation) == "10")
    }

    @Test
    func `description returns negative modifier only`() {
        let diceNotation = DiceNotation([
            .modifier(-10),
        ])
        #expect(String(describing: diceNotation) == "-10")
    }

    @Test
    func `description returns die and added modifier`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .modifier(10),
        ])
        #expect(String(describing: diceNotation) == "4d6 + 10")
    }

    @Test
    func `description returns die and subtracted modifier`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .modifier(-10),
        ])
        #expect(String(describing: diceNotation) == "4d6 - 10")
    }

    @Test
    func `description returns die added`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .die(.d8, count: 2),
        ])
        #expect(String(describing: diceNotation) == "4d6 + 2d8")
    }

    @Test
    func `description returns die subtracted`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .die(.d8, count: -2),
        ])
        #expect(String(describing: diceNotation) == "4d6 - 2d8")
    }

    @Test
    func `description returns modifier added`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .modifier(10),
            .modifier(6),
        ])
        #expect(String(describing: diceNotation) == "4d6 + 10 + 6")
    }

    @Test
    func `description returns modifier subtracted`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .modifier(10),
            .modifier(-6),
        ])
        #expect(String(describing: diceNotation) == "4d6 + 10 - 6")
    }

    @Test
    func `description returns mixed dice and modifiers`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .modifier(10),
            .die(.d8, count: -2),
            .modifier(-2),
        ])
        #expect(String(describing: diceNotation) == "4d6 + 10 - 2d8 - 2")
    }
}

struct DiceNotationFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `diceNotation() formats die only`() throws {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
        ])

        let formatter = DiceNotation.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(diceNotation)
        #expect(formatted == "4d6")

        let attributed = formatter.attributed.format(diceNotation)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.diceNotation == diceNotation)
        #expect(attributed.dice == diceNotation.dice[0])

        let range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)
    }

    @Test
    func `diceNotation() formats using locale`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: 1000),
            .die(.d8, count: 2000),
            .modifier(3000),
        ])

        let formatter = DiceNotation.FormatStyle().locale(Locale(identifier: "de_DE"))
        #expect(formatter.format(diceNotation) == "1.000d6 + 2.000d8 + 3.000")
    }

    @Test
    func `diceNotation() formats die of negative count only`() throws {
        let diceNotation = DiceNotation([
            .die(.d6, count: -4),
        ])

        let formatter = DiceNotation.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(diceNotation)
        #expect(formatted == "-4d6")

        let attributed = formatter.attributed.format(diceNotation)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.diceNotation == diceNotation)
        #expect(attributed.dice == diceNotation.dice[0])

        let range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)
    }

    @Test
    func `diceNotation() formats modifier only`() {
        let diceNotation = DiceNotation([
            .modifier(10),
        ])

        let formatter = DiceNotation.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(diceNotation)
        #expect(formatted == "10")

        let attributed = formatter.attributed.format(diceNotation)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.diceNotation == diceNotation)
        #expect(attributed.dice == diceNotation.dice[0])
    }

    @Test
    func `diceNotation() formats negative modifier only`() {
        let diceNotation = DiceNotation([
            .modifier(-10),
        ])

        let formatter = DiceNotation.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(diceNotation)
        #expect(formatted == "-10")

        let attributed = formatter.attributed.format(diceNotation)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.diceNotation == diceNotation)
        #expect(attributed.dice == diceNotation.dice[0])
    }

    @Test
    func `diceNotation() formats die and added modifier`() throws {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .modifier(10),
        ])

        let formatter = DiceNotation.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(diceNotation)
        #expect(formatted == "4d6 + 10")

        let attributed = formatter.attributed.format(diceNotation)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.diceNotation == diceNotation)

        var range = try #require(attributed.range(of: "4d6"))
        #expect(attributed[range].dice == diceNotation.dice[0])

        range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)

        range = try #require(attributed.range(of: "10"))
        #expect(attributed[range].dice == diceNotation.dice[1])
    }

    @Test
    func `diceNotation() formats die and subtracted modifier`() throws {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .modifier(-10),
        ])

        let formatter = DiceNotation.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(diceNotation)
        #expect(formatted == "4d6 - 10")

        let attributed = formatter.attributed.format(diceNotation)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.diceNotation == diceNotation)

        var range = try #require(attributed.range(of: "4d6"))
        #expect(attributed[range].dice == diceNotation.dice[0])

        range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)

        range = try #require(attributed.range(of: "10"))
        #expect(attributed[range].dice == diceNotation.dice[1])
    }

    @Test
    func `diceNotation() formats die added`() throws {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .die(.d8, count: 2),
        ])

        let formatter = DiceNotation.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(diceNotation)
        #expect(formatted == "4d6 + 2d8")

        let attributed = formatter.attributed.format(diceNotation)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.diceNotation == diceNotation)

        var range = try #require(attributed.range(of: "4d6"))
        #expect(attributed[range].dice == diceNotation.dice[0])

        range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)

        range = try #require(attributed.range(of: "2d8"))
        #expect(attributed[range].dice == diceNotation.dice[1])

        range = try #require(attributed.range(of: "d8"))
        #expect(attributed[range].die == .d8)
    }

    @Test
    func `diceNotation() formats die subtracted`() throws {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .die(.d8, count: -2),
        ])

        let formatter = DiceNotation.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(diceNotation)
        #expect(formatted == "4d6 - 2d8")

        let attributed = formatter.attributed.format(diceNotation)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.diceNotation == diceNotation)

        var range = try #require(attributed.range(of: "4d6"))
        #expect(attributed[range].dice == diceNotation.dice[0])

        range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)

        range = try #require(attributed.range(of: "2d8"))
        #expect(attributed[range].dice == diceNotation.dice[1])

        range = try #require(attributed.range(of: "d8"))
        #expect(attributed[range].die == .d8)
    }

    @Test
    func `diceNotation() formats modifier added`() throws {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .modifier(10),
            .modifier(6),
        ])

        let formatter = DiceNotation.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(diceNotation)
        #expect(formatted == "4d6 + 10 + 6")

        let attributed = formatter.attributed.format(diceNotation)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.diceNotation == diceNotation)

        var range = try #require(attributed.range(of: "4d6"))
        #expect(attributed[range].dice == diceNotation.dice[0])

        range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)

        range = try #require(attributed.range(of: "10"))
        #expect(attributed[range].dice == diceNotation.dice[1])

        range = try #require(attributed.range(of: "6", options: .backwards))
        #expect(attributed[range].dice == diceNotation.dice[2])
    }

    @Test
    func `diceNotation() formats modifier subtracted`() throws {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .modifier(10),
            .modifier(-6),
        ])

        let formatter = DiceNotation.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(diceNotation)
        #expect(formatted == "4d6 + 10 - 6")

        let attributed = formatter.attributed.format(diceNotation)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.diceNotation == diceNotation)

        var range = try #require(attributed.range(of: "4d6"))
        #expect(attributed[range].dice == diceNotation.dice[0])

        range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)

        range = try #require(attributed.range(of: "10"))
        #expect(attributed[range].dice == diceNotation.dice[1])

        range = try #require(attributed.range(of: "6", options: .backwards))
        #expect(attributed[range].dice == diceNotation.dice[2])
    }

    @Test
    func `diceNotation() formats mixed dice and modifiers`() throws {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .modifier(10),
            .die(.d8, count: -2),
            .modifier(-2),
        ])

        let formatter = DiceNotation.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(diceNotation)
        #expect(formatted == "4d6 + 10 - 2d8 - 2")

        let attributed = formatter.attributed.format(diceNotation)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.diceNotation == diceNotation)

        var range = try #require(attributed.range(of: "4d6"))
        #expect(attributed[range].dice == diceNotation.dice[0])

        range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)

        range = try #require(attributed.range(of: "10"))
        #expect(attributed[range].dice == diceNotation.dice[1])

        range = try #require(attributed.range(of: "2d8"))
        #expect(attributed[range].dice == diceNotation.dice[2])

        range = try #require(attributed.range(of: "d8"))
        #expect(attributed[range].die == .d8)

        range = try #require(attributed.range(of: "2", options: .backwards))
        #expect(attributed[range].dice == diceNotation.dice[3])
    }
}

struct DiceNotationInitTests {
    @Test
    func `init(_:) with dice list`() {
        let diceNotation = DiceNotation([
            .die(.d4, count: 4),
            .modifier(10),
        ])
        #expect(diceNotation.dice == [
            .die(.d4, count: 4),
            .modifier(10),
        ])
    }

    @Test
    func `init(arrayLiteral:) with dice list`() {
        let diceNotation: DiceNotation = [
            .die(.d4, count: 4),
            .modifier(10),
        ]
        #expect(diceNotation.dice == [
            .die(.d4, count: 4),
            .modifier(10),
        ])
    }

    @Test
    func `init(_:) with raw die`() {
        let diceNotation = DiceNotation(.d6)
        #expect(diceNotation.dice == [
            .die(.d6, count: 1),
        ])
    }

    @Test
    func `init(_:count:)`() {
        let diceNotation = DiceNotation(.d6, count: 4)
        #expect(diceNotation.dice == [
            .die(.d6, count: 4),
        ])
    }

    @Test
    func `init(_:count:modifier:)`() {
        let diceNotation = DiceNotation(.d6, count: 4, modifier: 10)
        #expect(diceNotation.dice == [
            .die(.d6, count: 4),
            .modifier(10),
        ])
    }
}

struct DiceNotationInitStringTests {
    @Test
    func `init(string:) with count and die`() {
        let diceNotation = DiceNotation(string: "4d6")
        #expect(diceNotation?.dice == [
            .die(.d6, count: 4),
        ])
    }

    @Test
    func `init(string:) with negative die count`() {
        let diceNotation = DiceNotation(string: "- 2d8")
        #expect(diceNotation?.dice == [
            .die(.d8, count: -2),
        ])
    }

    @Test
    func `init(string:) with negative die count and no spaces`() {
        let diceNotation = DiceNotation(string: "-2d8")
        #expect(diceNotation?.dice == [
            .die(.d8, count: -2),
        ])
    }

    @Test
    func `init(string:) with positive die count`() {
        let diceNotation = DiceNotation(string: "+ 3d12")
        #expect(diceNotation?.dice == [
            .die(.d12, count: 3),
        ])
    }

    @Test
    func `init(string:) with positive die count and no spaces`() {
        let diceNotation = DiceNotation(string: "+3d12")
        #expect(diceNotation?.dice == [
            .die(.d12, count: 3),
        ])
    }

    @Test
    func `init(string:) with die only`() {
        let diceNotation = DiceNotation(string: "d10")
        #expect(diceNotation?.dice == [
            .die(.d10, count: 1),
        ])
    }

    @Test(arguments: Die.allCases)
    func `init(string:) with each die`(die: Die) {
        let count: Int = .random(in: 1...20)
        let diceNotation = DiceNotation(string: "\(count)\(die)")
        #expect(diceNotation?.dice == [
            .die(die, count: count),
        ])
    }

    @Test(arguments: [5, 7, 13, 37])
    func `init(string:) with die of any number of sides`(sides: Int) throws {
        let die = try #require(Die(sides: sides))
        let diceNotation = DiceNotation(string: "1d\(sides)")
        #expect(diceNotation?.dice == [
            .die(die, count: 1),
        ])
    }

    @Test
    func `init(string:) returns nil for die with no sides`() {
        #expect(DiceNotation(string: "1d0") == nil)
    }

    @Test
    func `init(string:) with modifier only`() {
        let diceNotation = DiceNotation(string: "10")
        #expect(diceNotation?.dice == [
            .modifier(10),
        ])
    }

    @Test
    func `init(string:) with negative modifier only`() {
        let diceNotation = DiceNotation(string: "- 10")
        #expect(diceNotation?.dice == [
            .modifier(-10),
        ])
    }

    @Test
    func `init(string:) with negative modifier and no spaces only`() {
        let diceNotation = DiceNotation(string: "-10")
        #expect(diceNotation?.dice == [
            .modifier(-10),
        ])
    }

    @Test
    func `init(string:) with positive modifier only`() {
        let diceNotation = DiceNotation(string: "+ 10")
        #expect(diceNotation?.dice == [
            .modifier(10),
        ])
    }

    @Test
    func `init(string:) with positive modifier and no spaces only`() {
        let diceNotation = DiceNotation(string: "+ 10")
        #expect(diceNotation?.dice == [
            .modifier(10),
        ])
    }

    @Test
    func `init(string:) with die and modifier`() {
        let diceNotation = DiceNotation(string: "4d6 + 10")
        #expect(diceNotation?.dice == [
            .die(.d6, count: 4),
            .modifier(10),
        ])
    }

    @Test
    func `init(string:) with die and modifier without spaces`() {
        let diceNotation = DiceNotation(string: "4d6+10")
        #expect(diceNotation?.dice == [
            .die(.d6, count: 4),
            .modifier(10),
        ])
    }

    @Test
    func `init(string:) with die and negative modifier`() {
        let diceNotation = DiceNotation(string: "4d6 - 10")
        #expect(diceNotation?.dice == [
            .die(.d6, count: 4),
            .modifier(-10),
        ])
    }

    @Test
    func `init(string:) with die and negative modifier without spaces`() {
        let diceNotation = DiceNotation(string: "4d6-10")
        #expect(diceNotation?.dice == [
            .die(.d6, count: 4),
            .modifier(-10),
        ])
    }

    @Test
    func `init(string:) with die and negative modifier using figure dash`() {
        let diceNotation = DiceNotation(string: "4d6 \u{2012} 10")
        #expect(diceNotation?.dice == [
            .die(.d6, count: 4),
            .modifier(-10),
        ])
    }

    @Test
    func `init(string:) with die and negative modifier using minus sign`() {
        let diceNotation = DiceNotation(string: "4d6 \u{2212} 10")
        #expect(diceNotation?.dice == [
            .die(.d6, count: 4),
            .modifier(-10),
        ])
    }

    @Test
    func `init(string:) with die added`() {
        let diceNotation = DiceNotation(string: "4d6 + 2d8")
        #expect(diceNotation?.dice == [
            .die(.d6, count: 4),
            .die(.d8, count: 2),
        ])
    }

    @Test
    func `init(string:) with die added without spaces`() {
        let diceNotation = DiceNotation(string: "4d6+2d8")
        #expect(diceNotation?.dice == [
            .die(.d6, count: 4),
            .die(.d8, count: 2),
        ])
    }

    @Test
    func `init(string:) with die subtracted`() {
        let diceNotation = DiceNotation(string: "4d6 - 2d8")
        #expect(diceNotation?.dice == [
            .die(.d6, count: 4),
            .die(.d8, count: -2),
        ])
    }

    @Test
    func `init(string:) with die subtracted without spaces`() {
        let diceNotation = DiceNotation(string: "4d6-2d8")
        #expect(diceNotation?.dice == [
            .die(.d6, count: 4),
            .die(.d8, count: -2),
        ])
    }

    @Test
    func `init(string:) with die subtracted using figure dash`() {
        let diceNotation = DiceNotation(string: "4d6 \u{2012} 2d8")
        #expect(diceNotation?.dice == [
            .die(.d6, count: 4),
            .die(.d8, count: -2),
        ])
    }

    @Test
    func `init(string:) with die subtracted using minus sign`() {
        let diceNotation = DiceNotation(string: "4d6 \u{2212} 2d8")
        #expect(diceNotation?.dice == [
            .die(.d6, count: 4),
            .die(.d8, count: -2),
        ])
    }

    @Test
    func `init(string:) with modifier added`() {
        let diceNotation = DiceNotation(string: "4d6 + 10 + 6")
        #expect(diceNotation?.dice == [
            .die(.d6, count: 4),
            .modifier(10),
            .modifier(6),
        ])
    }

    @Test
    func `init(string:) with modifier subtracted`() {
        let diceNotation = DiceNotation(string: "4d6 + 10 - 6")
        #expect(diceNotation?.dice == [
            .die(.d6, count: 4),
            .modifier(10),
            .modifier(-6),
        ])
    }

    @Test
    func `init(string:) with mixed dice and modifiers`() {
        let diceNotation = DiceNotation(string: "4d6 + 10 - 2d8 - 2")
        #expect(diceNotation?.dice == [
            .die(.d6, count: 4),
            .modifier(10),
            .die(.d8, count: -2),
            .modifier(-2),
        ])
    }

    @Test(arguments: ["99999999999999999999d6", "1d99999999999999999999", "1d6 + 99999999999999999999"])
    func `init(string:) returns nil when number too large for Int`(string: String) {
        #expect(DiceNotation(string: string) == nil)
    }

    @Test
    func `init(stringLiteral:) parses string as dice diceNotation`() {
        let diceNotation: DiceNotation = "4d6 + 10"
        #expect(diceNotation.dice == [
            .die(.d6, count: 4),
            .modifier(10),
        ])
    }
}

struct DiceNotationRollableTests {
    @Test
    func `average is die average`() {
        let dice = Dice.die(.d6, count: 2)
        let diceNotation = DiceNotation([dice])
        #expect(diceNotation.average == dice.average)
    }

    @Test
    func `average is negative die average`() {
        let dice = Dice.die(.d6, count: -2)
        let diceNotation = DiceNotation([dice])
        #expect(diceNotation.average == dice.average)
    }

    @Test
    func `average is modifier value`() {
        let diceNotation = DiceNotation([.modifier(10)])
        #expect(diceNotation.average == 10)
    }

    @Test
    func `average is negative modifier value`() {
        let diceNotation = DiceNotation([.modifier(-10)])
        #expect(diceNotation.average == -10)
    }

    @Test
    func `average is sum of dice averages`() {
        let dice: [Dice] = [
            .die(.d6, count: 4),
            .die(.d8, count: 2),
        ]
        let diceNotation = DiceNotation(dice)
        #expect(diceNotation.average == dice[0].average + dice[1].average)
    }

    @Test
    func `average subtracts die with negative count`() {
        let dice: [Dice] = [
            .die(.d6, count: 4),
            .die(.d8, count: -2),
        ]
        let diceNotation = DiceNotation(dice)
        #expect(diceNotation.average == dice[0].average + dice[1].average)
    }

    @Test
    func `average rounds sum of dice towards zero`() {
        let diceNotation = DiceNotation([
            .die(.d8),
            .die(.d6),
        ])
        #expect(diceNotation.average == 8)
    }

    @Test
    func `average rounds sum of three dice towards zero`() {
        let diceNotation = DiceNotation([
            .die(.d8),
            .die(.d6),
            .die(.d4),
        ])
        #expect(diceNotation.average == 10)
    }

    @Test
    func `average rounds towards zero after subtracting die`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: 2),
            .die(.d4, count: -1),
        ])
        #expect(diceNotation.average == 4)
    }

    @Test
    func `average rounds dice before applying modifier`() {
        let diceNotation = DiceNotation([
            .die(.d4),
            .modifier(-3),
        ])
        #expect(diceNotation.average == -1)
    }

    @Test
    func `average rounds negative dice before adding modifier`() {
        let diceNotation = DiceNotation([
            .die(.d4, count: -1),
            .modifier(3),
        ])
        #expect(diceNotation.average == 1)
    }

    @Test
    func `average rounds negative dice before subtracting modifier`() {
        let diceNotation = DiceNotation([
            .die(.d4, count: -1),
            .modifier(-3),
        ])
        #expect(diceNotation.average == -5)
    }

    @Test
    func `average rounds sum of dice before applying modifier`() {
        let diceNotation = DiceNotation([
            .die(.d8),
            .die(.d6),
            .die(.d4),
            .modifier(-12),
        ])
        #expect(diceNotation.average == -2)
    }

    @Test
    func `average is sum of modifiers`() {
        let diceNotation = DiceNotation([
            .modifier(10),
            .modifier(6),
        ])
        #expect(diceNotation.average == 16)
    }

    @Test
    func `average subtracts negative modifier`() {
        let diceNotation = DiceNotation([
            .modifier(10),
            .modifier(-6),
        ])
        #expect(diceNotation.average == 4)
    }

    @Test
    func `average is sum of die and modifier`() {
        let dice = Dice.die(.d6, count: 2)
        let diceNotation = DiceNotation([dice, .modifier(10)])
        #expect(diceNotation.average == dice.average + 10)
    }

    @Test
    func `range is die range`() {
        let dice = Dice.die(.d6, count: 2)
        let diceNotation = DiceNotation([dice])
        #expect(diceNotation.range == dice.range)
    }

    @Test
    func `range is negative die range`() {
        let dice = Dice.die(.d6, count: -2)
        let diceNotation = DiceNotation([dice])
        #expect(diceNotation.range == dice.range)
    }

    @Test
    func `range is modifier value`() {
        let diceNotation = DiceNotation([.modifier(10)])
        #expect(diceNotation.range == 10...10)
    }

    @Test
    func `range is negative modifier value`() {
        let diceNotation = DiceNotation([.modifier(-10)])
        #expect(diceNotation.range == -10 ... -10)
    }

    @Test
    func `range is sum of dice ranges`() {
        let dice: [Dice] = [
            .die(.d6, count: 4),
            .die(.d8, count: 2),
        ]
        let diceNotation = DiceNotation(dice)
        #expect(diceNotation.range ==
            (dice[0].range.lowerBound + dice[1].range.lowerBound)
            ... (dice[0].range.upperBound + dice[1].range.upperBound))
    }

    @Test
    func `range subtracts die with negative count`() {
        let dice: [Dice] = [
            .die(.d6, count: 4),
            .die(.d8, count: -2),
        ]
        let diceNotation = DiceNotation(dice)
        #expect(diceNotation.range ==
            (dice[0].range.lowerBound + dice[1].range.lowerBound)
            ... (dice[0].range.upperBound + dice[1].range.upperBound))
    }

    @Test
    func `range is sum of modifiers`() {
        let diceNotation = DiceNotation([
            .modifier(10),
            .modifier(6),
        ])
        #expect(diceNotation.range == 16...16)
    }

    @Test
    func `range subtracts negative modifier`() {
        let diceNotation = DiceNotation([
            .modifier(10),
            .modifier(-6),
        ])
        #expect(diceNotation.range == 4...4)
    }

    @Test
    func `range is sum of die and modifier`() {
        let dice = Dice.die(.d6, count: 2)
        let diceNotation = DiceNotation([dice, .modifier(10)])
        #expect(diceNotation.range == (dice.range.lowerBound + 10)...(dice.range.upperBound + 10))
    }

    @Test(arguments: Die.allCases)
    func `roll()`(die: Die) {
        for _ in 0..<100 {
            let diceNotation = DiceNotation([
                .die(die, count: .random(in: 1...20)),
                .modifier(.random(in: 1...20)),
            ])
            #expect(diceNotation.range.contains(diceNotation.roll()))
        }
    }

    @Test(arguments: Die.allCases)
    func `roll() with negative count`(die: Die) {
        for _ in 0..<100 {
            let diceNotation = DiceNotation([
                .die(die, count: .random(in: -20 ... -1)),
                .modifier(.random(in: 1...20)),
            ])
            #expect(diceNotation.range.contains(diceNotation.roll()))
        }
    }

    @Test(arguments: Die.allCases)
    func `roll() with negative modifier`(die: Die) {
        for _ in 0..<100 {
            let diceNotation = DiceNotation([
                .die(die, count: .random(in: 1...20)),
                .modifier(.random(in: -20 ... -1)),
            ])
            #expect(diceNotation.range.contains(diceNotation.roll()))
        }
    }

    @Test
    func `roll() with die added`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .die(.d8, count: 2),
        ])
        #expect(diceNotation.range.contains(diceNotation.roll()))
    }

    @Test
    func `roll() with die subtracted`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .die(.d8, count: -2),
        ])
        #expect(diceNotation.range.contains(diceNotation.roll()))
    }

    struct CheatingRandomNumberGenerator: RandomNumberGenerator {
        mutating func next() -> UInt64 {
            UInt64.max
        }
    }

    @Test(arguments: Die.allCases)
    func `roll(using:)`(die: Die) {
        var generator = CheatingRandomNumberGenerator()
        let diceNotation = DiceNotation([
            .die(die, count: 2),
            .modifier(4),
        ])
        #expect(diceNotation.roll(using: &generator) == die.sides * 2 + 4)
    }

    struct WheatonRandomNumberGenerator: RandomNumberGenerator {
        mutating func next() -> UInt64 {
            1
        }
    }

    @Test
    func `roll(using:) rolls each die`() {
        var generator = WheatonRandomNumberGenerator()
        let diceNotation = DiceNotation([
            .die(.d6, count: 12),
            .die(.d8, count: 8),
        ])
        #expect(diceNotation.roll(using: &generator) == 20)
    }

    @Test
    func `roll(using:) rolls each die with die subtracted`() {
        var generator = WheatonRandomNumberGenerator()
        let diceNotation = DiceNotation([
            .die(.d6, count: 12),
            .die(.d8, count: -8),
            .modifier(3),
        ])
        #expect(diceNotation.roll(using: &generator) == 7)
    }
}

struct DiceNotationStringTests {
    @Test
    func `string returns die only`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
        ])
        #expect(diceNotation.string == "4d6")
    }

    @Test
    func `string returns die of negative count only`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: -4),
        ])
        #expect(diceNotation.string == "-4d6")
    }

    @Test
    func `string returns modifier only`() {
        let diceNotation = DiceNotation([
            .modifier(10),
        ])
        #expect(diceNotation.string == "10")
    }

    @Test
    func `string returns negative modifier only`() {
        let diceNotation = DiceNotation([
            .modifier(-10),
        ])
        #expect(diceNotation.string == "-10")
    }

    @Test
    func `string returns mixed dice and modifiers`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: 4),
            .die(.d8, count: -2),
            .modifier(10),
            .modifier(-3),
        ])
        #expect(diceNotation.string == "4d6 - 2d8 + 10 - 3")
    }

    @Test
    func `string returns large values without grouping`() {
        let diceNotation = DiceNotation([
            .die(.d6, count: 1000),
            .modifier(1000),
        ])
        #expect(diceNotation.string == "1000d6 + 1000")
    }
}
