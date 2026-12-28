//
//  DiceTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/25.
//

import Foundation
import Testing
@testable import FifthEdition

struct DiceCodableTests {
    @Test
    func `Dice encoded format is string`() throws {
        try testCodable(
            json: """
            "4d6 + 10"
            """,
            value: Dice.dice(.d6, count: 4) + 10,
        )
    }

    @Test
    func `Dice encoded format has no grouping`() throws {
        try testCodable(
            json: """
            "1000d6 + 1000"
            """,
            value: Dice.dice(.d6, count: 1000) + 1000,
        )
    }

    @Test
    func `Dice throws error when formula not parseable`() {
        let json = """
        "coin toss"
        """
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Dice.self, from: #require(json.data(using: .utf8)))
        }
    }
}

struct DiceComparableTests {
    static let ordered: [Dice] = [
        // Averages of -3.5, and 0.
        .dice(.d6, count: -1),
        0,

        // Averages of 1, and 1.25.
        .dice(.d1),
        1,
        10 / (.dice(.d4) - 2),

        // Averages of 2.5, and 3.5.
        .dice(.d4),
        .dice(.d6),
        .dice(.d6) * 1,
        .dice(.d6) / 1,

        // Averages of 4, 4.5, and 5.
        .dice(.d3, count: 2),
        4,
        .dice(.d8),
        .dice(.d6) + 1,
        .dice(.d4, count: 2),
        .dice(.d4) + .dice(.d4),

        // Averages of 6.5, 7, 7.175, 7.5, and 8.
        .dice(.d4) + 4,
        .dice(.d6, count: 2),
        .dice(.d6) * 2,
        .dice(.d20, count: 2, selection: .dropHighest(1)),
        .dice(.d20, count: 2, selection: .keepLowest(1)),
        .dice(.d4) + 5,
        .dice(.d6) * 2 + 1,

        // Averages of 10, 10.5, and 13.825.
        .dice(.d4) * 4,
        .dice(.d20),
        .dice(.d20, selection: .keepHighest(1)),
        .function(.ceiling, .dice(.d20)),
        .function(.floor, .dice(.d20)),
        .dice(.d20, count: 2, selection: .dropLowest(1)),
        .dice(.d20, count: 2, selection: .keepHighest(1)),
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
    func `description returns die only`() {
        let dice = Dice.dice(.d6, count: 4)
        #expect(String(describing: dice) == "4d6")
    }

    @Test
    func `description returns die of negative count only`() {
        let dice = Dice.dice(.d6, count: -4)
        #expect(String(describing: dice) == "-4d6")
    }

    @Test
    func `description returns modifier only`() {
        let dice = Dice.fixed(10)
        #expect(String(describing: dice) == "10")
    }

    @Test
    func `description returns negative modifier only`() {
        let dice = Dice.fixed(-10)
        #expect(String(describing: dice) == "-10")
    }

    @Test
    func `description returns die and added modifier`() {
        let dice = Dice.dice(.d6, count: 4) + 10
        #expect(String(describing: dice) == "4d6 + 10")
    }

    @Test
    func `description returns die and subtracted modifier`() {
        let dice = Dice.dice(.d6, count: 4) - 10
        #expect(String(describing: dice) == "4d6 - 10")
    }

    @Test
    func `description returns die added`() {
        let dice = Dice.dice(.d6, count: 4) + .dice(.d8, count: 2)
        #expect(String(describing: dice) == "4d6 + 2d8")
    }

    @Test
    func `description returns die subtracted`() {
        let dice = Dice.dice(.d6, count: 4) - .dice(.d8, count: 2)
        #expect(String(describing: dice) == "4d6 - 2d8")
    }

    @Test
    func `description returns modifier added`() {
        let dice = Dice.dice(.d6, count: 4) + 10 + 6
        #expect(String(describing: dice) == "4d6 + 10 + 6")
    }

    @Test
    func `description returns modifier subtracted`() {
        let dice = Dice.dice(.d6, count: 4) + 10 - 6
        #expect(String(describing: dice) == "4d6 + 10 - 6")
    }

    @Test
    func `description returns mixed dice and modifiers`() {
        let dice = Dice.dice(.d6, count: 4) + 10 - .dice(.d8, count: 2) - 2
        #expect(String(describing: dice) == "4d6 + 10 - 2d8 - 2")
    }

    static let grouped: [(Dice, String)] = [
        (10 - (.dice(.d6) + 1), "10 - (1d6 + 1)"),
        (10 - (.dice(.d6) - 1), "10 - (1d6 - 1)"),
        (10 + (.dice(.d6) - 1), "10 + (1d6 - 1)"),
        (.dice(.d6, count: .dice(.d4) + 1), "(1d4 + 1)d6"),
        (.dice(.d6, count: .dice(.d4)), "(1d4)d6"),
        (.dice(.d8) + .dice(.d6, count: .dice(.d4)), "1d8 + (1d4)d6"),
    ]

    @Test(arguments: grouped)
    func `description keeps grouping in parentheses`(dice: Dice, description: String) {
        #expect(String(describing: dice) == description)
    }

    static let products: [(Dice, String)] = [
        (.dice(.d6) * 10, "1d6 × 10"),
        (.dice(.d10, count: 2) * 1000, "2d10 × 1000"),
        ((.dice(.d6) + 1) * 10, "(1d6 + 1) × 10"),
        (.dice(.d6) + 1 * 10, "1d6 + 1 × 10"),
        (.dice(.d10) * .dice(.d10), "1d10 × 1d10"),
        (.dice(.d8, count: 2) / 2, "2d8 / 2"),
        (.dice(.d8) / (.dice(.d4) * 2), "1d8 / (1d4 × 2)"),
        (.dice(.d8) / .dice(.d4) * 2, "1d8 / 1d4 × 2"),
        (.dice(.d8) - .dice(.d4) * 2, "1d8 - 1d4 × 2"),
        (.dice(.d20) * 7.5, "1d20 × 7.5"),
        (.dice(.d6) * -2, "1d6 × -2"),
    ]

    @Test(arguments: products)
    func `description returns products and quotients`(dice: Dice, description: String) {
        let expected = description
            .replacing("1000", with: 1000.formatted(.number))
            .replacing("7.5", with: 7.5.formatted(.number))
        #expect(String(describing: dice) == expected)
    }

    static let functions: [(Dice, String)] = [
        (.function(.ceiling, .dice(.d6) / 2), "ceil(1d6 / 2)"),
        (.function(.floor, .dice(.d6) / 2), "floor(1d6 / 2)"),
        (.function(.round, .dice(.d6) / 2), "round(1d6 / 2)"),
        (.function(.ceiling, .dice(.d6) / 2) + 1, "ceil(1d6 / 2) + 1"),
        (.function(.ceiling, .dice(.d6) / 2) * 10, "ceil(1d6 / 2) × 10"),
        (.dice(.d6, count: .function(.ceiling, .dice(.d4) / 2)), "(ceil(1d4 / 2))d6"),
    ]

    @Test(arguments: functions)
    func `description returns functions`(dice: Dice, description: String) {
        #expect(String(describing: dice) == description)
    }

    static let variables: [(Dice, String)] = [
        (.dice(.d10) + .variable(.proficiencyBonus), "1d10 + PB"),
        (.dice(.d8) + 3 + .variable(.summonSpellLevel), "1d8 + 3 + summonSpellLevel"),
        (.dice(.d4, count: .variable(.summonSpellLevel) - 4) + 3, "(summonSpellLevel - 4)d4 + 3"),
        (.dice(.d100) + .variable(.prompt(Dice.Prompt(title: "Enter a Modifier"))), "1d100 + Enter a Modifier"),
    ]

    @Test(arguments: variables)
    func `description returns variables`(dice: Dice, description: String) {
        #expect(String(describing: dice) == description)
    }

    static let selections: [(Dice, String)] = [
        (.dice(.d20, count: 2, selection: .dropHighest(1)), "2d20dh1"),
        (.dice(.d6, count: 4, selection: .dropLowest(1)), "4d6dl1"),
        (.dice(.d20, count: 2, selection: .keepHighest(1)), "2d20kh1"),
        (.dice(.d20, count: 2, selection: .keepLowest(1)), "2d20kl1"),
        (.dice(.d6, count: 4, selection: .keepHighest(3)) + 2, "4d6kh3 + 2"),
        (.dice(.d6, count: .variable(.proficiencyBonus), selection: .dropLowest(1)), "(PB)d6dl1"),
    ]

    @Test(arguments: selections)
    func `description returns selection`(dice: Dice, description: String) {
        #expect(String(describing: dice) == description)
    }
}

struct DiceFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `dice() formats die only`() throws {
        let dice = Dice.dice(.d6, count: 4)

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
    func `dice() formats using locale`() {
        let dice = Dice.dice(.d6, count: 1000) + .dice(.d8, count: 2000) + 3000

        let formatter = Dice.FormatStyle().locale(Locale(identifier: "de_DE"))
        #expect(formatter.format(dice) == "1.000d6 + 2.000d8 + 3.000")
    }

    @Test
    func `dice() formats die of negative count only`() throws {
        let dice = Dice.dice(.d6, count: -4)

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
    func `dice() formats modifier only`() {
        let dice = Dice.fixed(10)

        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == "10")

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)
    }

    @Test
    func `dice() formats negative modifier only`() {
        let dice = Dice.fixed(-10)

        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == "-10")

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)
    }

    @Test
    func `dice() formats die and added modifier`() throws {
        let dice = Dice.dice(.d6, count: 4) + 10

        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == "4d6 + 10")

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)

        let range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)
    }

    @Test
    func `dice() formats die and subtracted modifier`() throws {
        let dice = Dice.dice(.d6, count: 4) - 10

        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == "4d6 - 10")

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)

        let range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)
    }

    @Test
    func `dice() formats die added`() throws {
        let dice = Dice.dice(.d6, count: 4) + .dice(.d8, count: 2)

        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == "4d6 + 2d8")

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)

        var range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)

        range = try #require(attributed.range(of: "d8"))
        #expect(attributed[range].die == .d8)
    }

    @Test
    func `dice() formats die subtracted`() throws {
        let dice = Dice.dice(.d6, count: 4) - .dice(.d8, count: 2)

        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == "4d6 - 2d8")

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)

        var range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)

        range = try #require(attributed.range(of: "d8"))
        #expect(attributed[range].die == .d8)
    }

    @Test
    func `dice() formats modifier added`() throws {
        let dice = Dice.dice(.d6, count: 4) + 10 + 6

        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == "4d6 + 10 + 6")

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)

        let range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)
    }

    @Test
    func `dice() formats modifier subtracted`() throws {
        let dice = Dice.dice(.d6, count: 4) + 10 - 6

        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == "4d6 + 10 - 6")

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)

        let range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)
    }

    @Test
    func `dice() formats mixed dice and modifiers`() throws {
        let dice = Dice.dice(.d6, count: 4) + 10 - .dice(.d8, count: 2) - 2

        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == "4d6 + 10 - 2d8 - 2")

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)

        var range = try #require(attributed.range(of: "d6"))
        #expect(attributed[range].die == .d6)

        range = try #require(attributed.range(of: "d8"))
        #expect(attributed[range].die == .d8)
    }

    static let grouped: [(Dice, String)] = [
        (10 - (.dice(.d6) + 1), "10 - (1d6 + 1)"),
        (10 - (.dice(.d6) - 1), "10 - (1d6 - 1)"),
        (10 + (.dice(.d6) - 1), "10 + (1d6 - 1)"),
        (.dice(.d6, count: .dice(.d4) + 1), "(1d4 + 1)d6"),
        (.dice(.d6, count: .dice(.d4)), "(1d4)d6"),
        (.dice(.d8) + .dice(.d6, count: .dice(.d4)), "1d8 + (1d4)d6"),
    ]

    @Test(arguments: grouped)
    func `dice() keeps grouping in parentheses`(dice: Dice, expected: String) {
        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)
    }

    static let products: [(Dice, String)] = [
        (.dice(.d6) * 10, "1d6 × 10"),
        (.dice(.d10, count: 2) * 1000, "2d10 × 1,000"),
        ((.dice(.d6) + 1) * 10, "(1d6 + 1) × 10"),
        (.dice(.d6) + 1 * 10, "1d6 + 1 × 10"),
        (.dice(.d8, count: 2) / 2, "2d8 ÷ 2"),
        (.dice(.d8) / (.dice(.d4) * 2), "1d8 ÷ (1d4 × 2)"),
        (.dice(.d20) * 7.5, "1d20 × 7.5"),
    ]

    @Test(arguments: products)
    func `dice() formats products and quotients`(dice: Dice, expected: String) {
        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)
    }

    static let functions: [(Dice, String)] = [
        (.function(.ceiling, .dice(.d6) / 2), "ceil(1d6 ÷ 2)"),
        (.function(.floor, .dice(.d6) / 2), "floor(1d6 ÷ 2)"),
        (.function(.round, .dice(.d6) / 2), "round(1d6 ÷ 2)"),
        (.function(.ceiling, .dice(.d6) / 2) + 1, "ceil(1d6 ÷ 2) + 1"),
        (.dice(.d6, count: .function(.ceiling, .dice(.d4) / 2)), "(ceil(1d4 ÷ 2))d6"),
    ]

    @Test(arguments: functions)
    func `dice() formats functions`(dice: Dice, expected: String) {
        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)
    }

    static let variables: [(Dice, String)] = [
        (.dice(.d10) + .variable(.proficiencyBonus), "1d10 + PB"),
        (.dice(.d8) + 3 + .variable(.summonSpellLevel), "1d8 + 3 + the spell's level"),
        (.dice(.d4, count: .variable(.summonSpellLevel) - 4) + 3, "(the spell's level - 4)d4 + 3"),
        (.dice(.d6) + .variable(.summonClassLevel), "1d6 + your class level"),
        (.dice(.d8) + .variable(.spellcastingModifier), "1d8 + your spellcasting modifier"),
        (.dice(.d100) + .variable(.prompt(Dice.Prompt(title: "Enter a Modifier"))), "1d100 + Enter a Modifier"),
    ]

    @Test(arguments: variables)
    func `dice() formats variables`(dice: Dice, expected: String) {
        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)
    }

    static let selections: [(Dice, String)] = [
        (.dice(.d20, count: 2, selection: .dropHighest(1)), "2d20dh1"),
        (.dice(.d6, count: 4, selection: .dropLowest(1)), "4d6dl1"),
        (.dice(.d20, count: 2, selection: .keepHighest(1)), "2d20kh1"),
        (.dice(.d20, count: 2, selection: .keepLowest(1)), "2d20kl1"),
        (.dice(.d6, count: 4, selection: .keepHighest(3)) + 2, "4d6kh3 + 2"),
        (.dice(.d6, count: .variable(.proficiencyBonus), selection: .dropLowest(1)), "(PB)d6dl1"),
    ]

    @Test(arguments: selections)
    func `dice() formats selection`(dice: Dice, expected: String) {
        let formatter = Dice.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(dice)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.dice == dice)
    }

    @Test
    func `dice() formats selection using locale`() {
        let dice = Dice.dice(.d6, count: 2000, selection: .keepHighest(1000))

        let formatter = Dice.FormatStyle().locale(Locale(identifier: "de_DE"))
        #expect(formatter.format(dice) == "2.000d6kh1.000")
    }

    @Test
    func `dice(roll:) sets the roll on the attributed text`() {
        let dice = Dice.dice(.d12, count: 19) + 133
        let roll = MarkupRoll.dice(.dice(dice), name: nil)

        let formatter = Dice.FormatStyle.dice(roll: roll).locale(Self.locale)
        #expect(formatter.format(dice) == "19d12 + 133")

        let attributed = formatter.attributed.format(dice)
        #expect(String(attributed.characters) == "19d12 + 133")
        #expect(attributed.roll == roll)
    }

    @Test
    func `dice() sets no roll`() {
        let dice = Dice.dice(.d12, count: 19) + 133

        let attributed = Dice.FormatStyle().locale(Self.locale).attributed.format(dice)
        #expect(attributed.roll == nil)
    }
}

struct DiceInitStringTests {
    @Test
    func `init(string:) with count and die`() {
        let dice = Dice(string: "4d6")
        #expect(dice == Dice.dice(.d6, count: 4))
    }

    @Test
    func `init(string:) with negative die count`() {
        let dice = Dice(string: "- 2d8")
        #expect(dice == Dice.dice(.d8, count: -2))
    }

    @Test
    func `init(string:) with negative die count and no spaces`() {
        let dice = Dice(string: "-2d8")
        #expect(dice == Dice.dice(.d8, count: -2))
    }

    @Test
    func `init(string:) with positive die count`() {
        let dice = Dice(string: "+ 3d12")
        #expect(dice == Dice.dice(.d12, count: 3))
    }

    @Test
    func `init(string:) with positive die count and no spaces`() {
        let dice = Dice(string: "+3d12")
        #expect(dice == Dice.dice(.d12, count: 3))
    }

    @Test
    func `init(string:) with die only`() {
        let dice = Dice(string: "d10")
        #expect(dice == Dice.dice(.d10, count: 1))
    }

    @Test(arguments: Die.allCases)
    func `init(string:) with each die`(die: Die) {
        let count: Int = .random(in: 1...20)
        let dice = Dice(string: "\(count)\(die)")
        #expect(dice == Dice(die, count: count))
    }

    @Test(arguments: [5, 7, 13, 37])
    func `init(string:) with die of any number of sides`(sides: Int) throws {
        let die = try #require(Die(sides: sides))
        let dice = Dice(string: "1d\(sides)")
        #expect(dice == Dice.dice(die, count: 1))
    }

    @Test
    func `init(string:) returns nil for die with no sides`() {
        #expect(Dice(string: "1d0") == nil)
    }

    @Test
    func `init(string:) with modifier only`() {
        let dice = Dice(string: "10")
        #expect(dice == Dice.fixed(10))
    }

    @Test
    func `init(string:) with negative modifier only`() {
        let dice = Dice(string: "- 10")
        #expect(dice == Dice.fixed(-10))
    }

    @Test
    func `init(string:) with negative modifier and no spaces only`() {
        let dice = Dice(string: "-10")
        #expect(dice == Dice.fixed(-10))
    }

    @Test
    func `init(string:) with positive modifier only`() {
        let dice = Dice(string: "+ 10")
        #expect(dice == Dice.fixed(10))
    }

    @Test
    func `init(string:) with positive modifier and no spaces only`() {
        let dice = Dice(string: "+ 10")
        #expect(dice == Dice.fixed(10))
    }

    @Test
    func `init(string:) with die and modifier`() {
        let dice = Dice(string: "4d6 + 10")
        #expect(dice == Dice.dice(.d6, count: 4) + 10)
    }

    @Test
    func `init(string:) with die and modifier without spaces`() {
        let dice = Dice(string: "4d6+10")
        #expect(dice == Dice.dice(.d6, count: 4) + 10)
    }

    @Test
    func `init(string:) with die and negative modifier`() {
        let dice = Dice(string: "4d6 - 10")
        #expect(dice == Dice.dice(.d6, count: 4) - 10)
    }

    @Test
    func `init(string:) with die and negative modifier without spaces`() {
        let dice = Dice(string: "4d6-10")
        #expect(dice == Dice.dice(.d6, count: 4) - 10)
    }

    @Test
    func `init(string:) with die and negative modifier using figure dash`() {
        let dice = Dice(string: "4d6 \u{2012} 10")
        #expect(dice == Dice.dice(.d6, count: 4) - 10)
    }

    @Test
    func `init(string:) with die and negative modifier using minus sign`() {
        let dice = Dice(string: "4d6 \u{2212} 10")
        #expect(dice == Dice.dice(.d6, count: 4) - 10)
    }

    @Test
    func `init(string:) with die added`() {
        let dice = Dice(string: "4d6 + 2d8")
        #expect(dice == Dice.dice(.d6, count: 4) + .dice(.d8, count: 2))
    }

    @Test
    func `init(string:) with die added without spaces`() {
        let dice = Dice(string: "4d6+2d8")
        #expect(dice == Dice.dice(.d6, count: 4) + .dice(.d8, count: 2))
    }

    @Test
    func `init(string:) with die subtracted`() {
        let dice = Dice(string: "4d6 - 2d8")
        #expect(dice == Dice.dice(.d6, count: 4) - .dice(.d8, count: 2))
    }

    @Test
    func `init(string:) with die subtracted without spaces`() {
        let dice = Dice(string: "4d6-2d8")
        #expect(dice == Dice.dice(.d6, count: 4) - .dice(.d8, count: 2))
    }

    @Test
    func `init(string:) with die subtracted using figure dash`() {
        let dice = Dice(string: "4d6 \u{2012} 2d8")
        #expect(dice == Dice.dice(.d6, count: 4) - .dice(.d8, count: 2))
    }

    @Test
    func `init(string:) with die subtracted using minus sign`() {
        let dice = Dice(string: "4d6 \u{2212} 2d8")
        #expect(dice == Dice.dice(.d6, count: 4) - .dice(.d8, count: 2))
    }

    @Test
    func `init(string:) with modifier added`() {
        let dice = Dice(string: "4d6 + 10 + 6")
        #expect(dice == Dice.dice(.d6, count: 4) + 10 + 6)
    }

    @Test
    func `init(string:) with modifier subtracted`() {
        let dice = Dice(string: "4d6 + 10 - 6")
        #expect(dice == Dice.dice(.d6, count: 4) + 10 - 6)
    }

    @Test
    func `init(string:) with mixed dice and modifiers`() {
        let dice = Dice(string: "4d6 + 10 - 2d8 - 2")
        #expect(dice == Dice.dice(.d6, count: 4) + 10 - .dice(.d8, count: 2) - 2)
    }

    @Test(arguments: ["99999999999999999999d6", "1d99999999999999999999", "1d6 + 99999999999999999999"])
    func `init(string:) returns nil when number too large for Int`(string: String) {
        #expect(Dice(string: string) == nil)
    }

    @Test
    func `init(stringLiteral:) parses string as dice`() {
        let dice: Dice = "4d6 + 10"
        #expect(dice == Dice.dice(.d6, count: 4) + 10)
    }

    static let grouped: [(Dice, String)] = [
        (10 - (.dice(.d6) + 1), "10 - (1d6 + 1)"),
        (10 - (.dice(.d6) - 1), "10 - (1d6 - 1)"),
        (10 + (.dice(.d6) - 1), "10 + (1d6 - 1)"),
        (.dice(.d6, count: .dice(.d4) + 1), "(1d4 + 1)d6"),
        (.dice(.d6, count: .dice(.d4)), "(1d4)d6"),
        (.dice(.d8) + .dice(.d6, count: .dice(.d4)), "1d8 + (1d4)d6"),
    ]

    @Test(arguments: grouped)
    func `init(string:) with parentheses`(dice: Dice, string: String) {
        #expect(Dice(string: string) == dice)
    }

    @Test
    func `init(string:) with parentheses and no spaces`() {
        let dice = Dice(string: "10-(1d6+1)")
        #expect(dice == 10 - (.dice(.d6) + 1))
    }

    @Test
    func `init(string:) with spaces inside parentheses`() {
        let dice = Dice(string: "10 - ( 1d6 + 1 )")
        #expect(dice == 10 - (.dice(.d6) + 1))
    }

    @Test
    func `init(string:) with parentheses around a single term`() {
        let dice = Dice(string: "(4)d6 + (10)")
        #expect(dice == Dice.dice(.d6, count: 4) + 10)
    }

    @Test
    func `init(string:) with negative parentheses`() {
        let dice = Dice(string: "-(1d6 + 1)")
        #expect(dice == 0 - (.dice(.d6) + 1))
    }

    @Test(arguments: ["(1d6 + 1", "1d6 + 1)", "()", "(1d6 +)", "10 (1d6)"])
    func `init(string:) returns nil for unbalanced or empty parentheses`(string: String) {
        #expect(Dice(string: string) == nil)
    }

    @Test(arguments: ["", " "])
    func `init(string:) returns nil for empty string`(string: String) {
        #expect(Dice(string: string) == nil)
    }

    @Test(arguments: [" 4d6", "4d6 ", "4D6"])
    func `init(string:) with surrounding spaces or capital die`(string: String) {
        #expect(Dice(string: string) == Dice.dice(.d6, count: 4))
    }

    @Test
    func `init(string:) with signed term after operator`() {
        let dice = Dice(string: "4d6 + -2")
        #expect(dice == Dice.dice(.d6, count: 4) + .fixed(-2))
    }

    static let products: [(Dice, String)] = [
        (.dice(.d6) * 10, "1d6 × 10"),
        (.dice(.d10, count: 2) * 1000, "2d10 × 1000"),
        ((.dice(.d6) + 1) * 10, "(1d6 + 1) × 10"),
        (.dice(.d6) + 1 * 10, "1d6 + 1 × 10"),
        (.dice(.d10) * .dice(.d10), "1d10 × 1d10"),
        (.dice(.d8, count: 2) / 2, "2d8 / 2"),
        (.dice(.d8) / (.dice(.d4) * 2), "1d8 / (1d4 × 2)"),
        (.dice(.d8) / .dice(.d4) * 2, "1d8 / 1d4 × 2"),
        (.dice(.d8) - .dice(.d4) * 2, "1d8 - 1d4 × 2"),
        (.dice(.d20) * 7.5, "1d20 × 7.5"),
        (.dice(.d6) * -2, "1d6 × -2"),
    ]

    @Test(arguments: products)
    func `init(string:) with products and quotients`(dice: Dice, string: String) {
        #expect(Dice(string: string) == dice)
    }

    @Test(arguments: ["1d6×10", "1d6 x 10", "1d6 X 10", "1d6*10", "1d6 * 10"])
    func `init(string:) with each multiplication sign`(string: String) {
        #expect(Dice(string: string) == .dice(.d6) * 10)
    }

    @Test(arguments: ["2d8/2", "2d8 / 2", "2d8 ÷ 2"])
    func `init(string:) with each division sign`(string: String) {
        #expect(Dice(string: string) == .dice(.d8, count: 2) / 2)
    }

    @Test
    func `init(string:) multiplies before adding`() {
        let dice = Dice(string: "2 + 1d6 × 10 - 4")
        #expect(dice == 2 + .dice(.d6) * 10 - 4)
    }

    @Test
    func `init(string:) with thousands separators`() {
        let dice = Dice(string: "2d10 × 1,000 + 1,000,000")
        #expect(dice == .dice(.d10, count: 2) * 1000 + 1_000_000)
    }

    @Test(arguments: ["1d6 × 1,00", "1d6 × 1,0000", "1d6 ×", "× 10", "1d6 × × 10", "1d6 × 7."])
    func `init(string:) returns nil for malformed product`(string: String) {
        #expect(Dice(string: string) == nil)
    }

    static let functions: [(Dice, String)] = [
        (.function(.ceiling, .dice(.d6) / 2), "ceil(1d6 / 2)"),
        (.function(.floor, .dice(.d6) / 2), "floor(1d6 / 2)"),
        (.function(.round, .dice(.d6) / 2), "round(1d6 / 2)"),
        (.function(.ceiling, .dice(.d6) / 2) + 1, "ceil(1d6 / 2) + 1"),
        (.function(.ceiling, .dice(.d6) / 2) * 10, "ceil(1d6 / 2) × 10"),
        (.dice(.d6, count: .function(.ceiling, .dice(.d4) / 2)), "(ceil(1d4 / 2))d6"),
    ]

    @Test(arguments: functions)
    func `init(string:) with functions`(dice: Dice, string: String) {
        #expect(Dice(string: string) == dice)
    }

    @Test
    func `init(string:) with function as count of dice without parentheses`() {
        let dice = Dice(string: "ceil(1d4 / 2)d6")
        #expect(dice == .dice(.d6, count: .function(.ceiling, .dice(.d4) / 2)))
    }

    @Test
    func `init(string:) with negative function`() {
        let dice = Dice(string: "-ceil(1d6 / 2)")
        #expect(dice == 0 - .function(.ceiling, .dice(.d6) / 2))
    }

    @Test(arguments: ["ceil", "ceil 1d6", "ceil(1d6", "ceil()", "sqrt(1d6)", "Ceil(1d6)"])
    func `init(string:) returns nil for malformed or unknown function`(string: String) {
        #expect(Dice(string: string) == nil)
    }

    static let variables: [(Dice, String)] = [
        (.dice(.d10) + .variable(.proficiencyBonus), "1d10 + PB"),
        (.dice(.d8) + 3 + .variable(.summonSpellLevel), "1d8 + 3 + summonSpellLevel"),
        (.dice(.d4, count: .variable(.summonSpellLevel) - 4) + 3, "(summonSpellLevel - 4)d4 + 3"),
        (.dice(.d6) + .variable(.summonClassLevel), "1d6 + summonClassLevel"),
        (.dice(.d8) + .variable(.spellcastingModifier), "1d8 + {{spellcasting_mod}}"),
        (.variable(.spellcastingModifier), "{{spellcasting_mod}}"),
        (.dice(.d4, count: .variable(.proficiencyBonus)), "(PB)d4"),
        (
            .dice(.d100) + .variable(.prompt(Dice.Prompt(title: "Enter a Modifier", defaultValue: 10))),
            "1d100 + #$prompt_number:title=Enter a Modifier,default=10$#",
        ),
        (
            .function(.ceiling, .variable(.prompt(Dice.Prompt(title: "Enter a Size"))) / 10),
            "ceil(#$prompt_number:title=Enter a Size$# / 10)",
        ),
        (
            .variable(.prompt(Dice.Prompt(title: "Enter Strength Score"))) * 7.5,
            "#$prompt_number:title=Enter Strength Score$# × 7.5",
        ),
    ]

    @Test(arguments: variables)
    func `init(string:) with variables`(dice: Dice, string: String) {
        #expect(Dice(string: string) == dice)
    }

    @Test
    func `init(string:) with variable as count of dice without parentheses`() {
        let dice = Dice(string: "PBd4")
        #expect(dice == .dice(.d4, count: .variable(.proficiencyBonus)))
    }

    @Test
    func `init(string:) with prompt options in any order`() {
        let dice = Dice(string: "1d6 + #$prompt_number:default=0,min=0,max=2,title=Enter +2$#")
        let prompt = Dice.Prompt(title: "Enter +2", defaultValue: 0, minimum: 0, maximum: 2)
        #expect(dice == .dice(.d6) + .variable(.prompt(prompt)))
    }

    @Test(arguments: [
        "1d6 + #$prompt_number:title=Enter a Number",
        "1d6 + #$prompt_number:default=2$#",
        "1d6 + #$prompt_number:title=Enter a Number,step=2$#",
        "1d6 + #$prompt_number:title$#",
        "1d6 + pb",
        "1d6 + summonLevel",
    ])
    func `init(string:) returns nil for malformed prompt or unknown variable`(string: String) {
        #expect(Dice(string: string) == nil)
    }

    static let selections: [(Dice, String)] = [
        (.dice(.d20, count: 2, selection: .dropHighest(1)), "2d20dh1"),
        (.dice(.d6, count: 4, selection: .dropLowest(1)), "4d6dl1"),
        (.dice(.d20, count: 2, selection: .keepHighest(1)), "2d20kh1"),
        (.dice(.d20, count: 2, selection: .keepLowest(1)), "2d20kl1"),
        (.dice(.d6, count: 4, selection: .keepHighest(3)) + 2, "4d6kh3 + 2"),
        (.dice(.d6, count: .variable(.proficiencyBonus), selection: .dropLowest(1)), "PBd6dl1"),
        (.dice(.d20, count: 2, selection: .keepHighest(1)) * 2, "2d20kh1x2"),
    ]

    @Test(arguments: selections)
    func `init(string:) with selection`(dice: Dice, string: String) {
        #expect(Dice(string: string) == dice)
    }

    @Test
    func `init(string:) keeps highest by default`() {
        #expect(Dice(string: "2d20k1") == .dice(.d20, count: 2, selection: .keepHighest(1)))
    }

    @Test
    func `init(string:) drops lowest by default`() {
        #expect(Dice(string: "4d6d1") == .dice(.d6, count: 4, selection: .dropLowest(1)))
    }

    @Test(arguments: [
        ("2d20dh", Dice.Selection.dropHighest(1)),
        ("2d20dl", .dropLowest(1)),
        ("2d20d", .dropLowest(1)),
        ("2d20kh", .keepHighest(1)),
        ("2d20kl", .keepLowest(1)),
        ("2d20k", .keepHighest(1)),
    ])
    func `init(string:) selects one die by default`(string: String, selection: Dice.Selection) {
        #expect(Dice(string: string) == .dice(.d20, count: 2, selection: selection))
    }

    @Test
    func `init(string:) with selection and no count of dice`() {
        #expect(Dice(string: "d20kh1") == .dice(.d20, selection: .keepHighest(1)))
    }

    @Test(arguments: [
        "2d20 kh1",
        "2d20h1",
        "2d20kh1.5",
        "2d20khl1",
        "2kh1",
        "kh1",
    ])
    func `init(string:) returns nil for malformed selection`(string: String) {
        #expect(Dice(string: string) == nil)
    }
}

struct DiceInitTests {
    @Test
    func `dice(_:count:) defaults to one die`() {
        let dice = Dice.dice(.d4)
        #expect(dice == .dice(.d4, count: .fixed(1)))
    }

    @Test
    func `init(integerLiteral:) is a number`() {
        let dice: Dice = 10
        #expect(dice == .fixed(10))
    }

    @Test
    func `init(_:) with raw die`() {
        let dice = Dice(.d6)
        #expect(dice == Dice.dice(.d6, count: 1))
    }

    @Test
    func `init(_:count:)`() {
        let dice = Dice(.d6, count: 4)
        #expect(dice == Dice.dice(.d6, count: 4))
    }

    @Test
    func `init(_:count:modifier:)`() {
        let dice = Dice(.d6, count: 4, modifier: 10)
        #expect(dice == Dice.dice(.d6, count: 4) + 10)
    }

    @Test
    func `init(_:count:modifier:) with negative modifier`() {
        let dice = Dice(.d6, count: 4, modifier: -10)
        #expect(dice == Dice.dice(.d6, count: 4) - 10)
    }
}

struct DiceOperatorTests {
    @Test
    func `+ adds notations`() {
        let dice = Dice.dice(.d6, count: 4) + 10
        #expect(dice == .operation(.add, .dice(.d6, count: 4), .fixed(10)))
    }

    @Test
    func `- subtracts notations`() {
        let dice = Dice.dice(.d6, count: 4) - 10
        #expect(dice == .operation(.subtract, .dice(.d6, count: 4), .fixed(10)))
    }

    @Test
    func `- negates dice`() {
        let dice = -Dice.dice(.d6, count: 4)
        #expect(dice == .dice(.d6, count: .fixed(-4)))
    }

    @Test
    func `- negates fixed number`() {
        let dice = -Dice.fixed(10)
        #expect(dice == .fixed(-10))
    }

    @Test
    func `- subtracts anything else from zero`() {
        let dice = -(Dice.dice(.d6, count: 4) + 10)
        #expect(dice == .operation(.subtract, .fixed(0), .operation(.add, .dice(.d6, count: 4), .fixed(10))))
    }

    @Test
    func `operators associate to the left`() {
        let dice = Dice.dice(.d6, count: 4) + 10 - .dice(.d8)
        #expect(dice == .operation(
            .subtract,
            .operation(.add, .dice(.d6, count: 4), .fixed(10)),
            .dice(.d8),
        ))
    }

    @Test
    func `* multiplies notations`() {
        let dice = Dice.dice(.d6, count: 4) * 10
        #expect(dice == .operation(.multiply, .dice(.d6, count: 4), .fixed(10)))
    }

    @Test
    func `/ divides notations`() {
        let dice = Dice.dice(.d6, count: 4) / 10
        #expect(dice == .operation(.divide, .dice(.d6, count: 4), .fixed(10)))
    }

    @Test
    func `init(floatLiteral:) is a number`() {
        let dice: Dice = 7.5
        #expect(dice == .fixed(7.5))
    }

    @Test
    func `+ adds a die`() {
        let dice: Dice = .dice(.d6, count: 2) + .d8
        #expect(dice == .operation(.add, .dice(.d6, count: 2), .dice(.d8)))
    }

    @Test
    func `+ adds to a die`() {
        let dice: Dice = .d6 + 4
        #expect(dice == .operation(.add, .dice(.d6), 4))
    }

    @Test
    func `- subtracts a die`() {
        let dice: Dice = 10 - .d4
        #expect(dice == .operation(.subtract, 10, .dice(.d4)))
    }

    @Test
    func `- subtracts from a die`() {
        let dice: Dice = .d4 - 1
        #expect(dice == .operation(.subtract, .dice(.d4), 1))
    }

    @Test
    func `* by a die sets the number of dice`() {
        let dice = Dice.fixed(2) * .d6
        #expect(dice == .dice(.d6, count: 2))
    }

    @Test
    func `* of a die sets the number of dice`() {
        let dice: Dice = .d6 * 2
        #expect(dice == .dice(.d6, count: 2))
    }

    @Test
    func `* of a die and variable sets the number of dice`() {
        let dice: Dice = .variable(.proficiencyBonus) * .d6
        #expect(dice == .dice(.d6, count: .variable(.proficiencyBonus)))
        #expect(dice == .d6 * .variable(.proficiencyBonus))
    }

    @Test
    func `* of a rolled notation and die multiplies them`() {
        let dice: Dice = .dice(.d4) * .d6
        #expect(dice == .operation(.multiply, .dice(.d4), .dice(.d6)))
    }

    @Test
    func `* of a die and rolled notation multiplies them`() {
        let dice: Dice = .d6 * .dice(.d4)
        #expect(dice == .operation(.multiply, .dice(.d6), .dice(.d4)))
    }

    @Test
    func `* of a number and two dice multiplies the last`() {
        let dice: Dice = 2 * .d6 * .d4
        #expect(dice == .operation(.multiply, .dice(.d6, count: 2), .dice(.d4)))
    }

    @Test
    func `* of notations does not set the number of dice`() {
        let dice: Dice = .dice(.d6) * 2
        #expect(dice == .operation(.multiply, .dice(.d6), 2))
    }

    @Test
    func `/ divides by a die`() {
        let dice: Dice = 10 / .d4
        #expect(dice == .operation(.divide, 10, .dice(.d4)))
    }

    @Test
    func `/ divides a die`() {
        let dice: Dice = .d6 / 2
        #expect(dice == .operation(.divide, .dice(.d6), 2))
    }

    @Test
    func `operators combine dice and numbers`() {
        let dice: Dice = .d6 * 2 + 3 * .d8 - 4
        #expect(dice == .dice(.d6, count: 2) + .dice(.d8, count: 3) - 4)
    }

    @Test
    func `operators combine single dice and numbers`() {
        let dice: Dice = .d8 + .d6 + .d4 + 4
        #expect(dice == .dice(.d8) + .dice(.d6) + .dice(.d4) + 4)
    }
}

struct DiceRollableTests {
    @Test(arguments: Die.allCases)
    func `average of single dice have expected values`(die: Die) {
        #expect(Dice.dice(die, count: 1).average == die.average)
    }

    @Test(arguments: Die.allCases)
    func `average of two dice have expected values`(die: Die) {
        #expect(Dice.dice(die, count: 2).average == die.sides + 1)
    }

    @Test(arguments: Die.allCases)
    func `average of negative dice have expected values`(die: Die) {
        #expect(Dice.dice(die, count: -2).average == -(die.sides + 1))
    }

    @Test
    func `average of negative single die rounds down`() {
        #expect(Dice.dice(.d6, count: -1).average == -4)
    }

    @Test(arguments: Die.allCases)
    func `range of single dice have expected values`(die: Die) {
        #expect(Dice.dice(die, count: 1).range == die.range)
    }

    @Test(arguments: Die.allCases)
    func `range of two dice have expected values`(die: Die) {
        #expect(Dice.dice(die, count: 2).range == 2...(die.sides * 2))
    }

    @Test(arguments: Die.allCases)
    func `range of negative dice have expected values`(die: Die) {
        #expect(Dice.dice(die, count: -2).range == (-die.sides * 2) ... -2)
    }

    @Test
    func `average is die average`() {
        let dice = Dice.dice(.d6, count: 2)
        #expect(dice.average == 7)
    }

    @Test
    func `average is negative die average`() {
        let dice = Dice.dice(.d6, count: -2)
        #expect(dice.average == -7)
    }

    @Test
    func `average is modifier value`() {
        let dice = Dice.fixed(10)
        #expect(dice.average == 10)
    }

    @Test
    func `average is negative modifier value`() {
        let dice = Dice.fixed(-10)
        #expect(dice.average == -10)
    }

    @Test
    func `average is sum of dice averages`() {
        let dice = Dice.dice(.d6, count: 4) + .dice(.d8, count: 2)
        #expect(dice.average == 23)
    }

    @Test
    func `average subtracts die`() {
        let dice = Dice.dice(.d6, count: 4) - .dice(.d8, count: 2)
        #expect(dice.average == 5)
    }

    @Test
    func `average rounds down sum of dice`() {
        let dice = Dice.dice(.d8, count: 1) + .dice(.d6, count: 1)
        #expect(dice.average == 8)
    }

    @Test
    func `average rounds down sum of three dice`() {
        let dice = Dice.dice(.d8, count: 1) + .dice(.d6, count: 1) + .dice(.d4, count: 1)
        #expect(dice.average == 10)
    }

    @Test
    func `average rounds down after subtracting die`() {
        let dice = Dice.dice(.d6, count: 2) - .dice(.d4, count: 1)
        #expect(dice.average == 4)
    }

    @Test
    func `average rounds down after subtracting modifier`() {
        let dice = Dice.dice(.d4, count: 1) - 3
        #expect(dice.average == -1)
    }

    @Test
    func `average rounds down after adding modifier to negative dice`() {
        let dice = Dice.dice(.d4, count: -1) + 3
        #expect(dice.average == 0)
    }

    @Test
    func `average rounds down after subtracting modifier from negative dice`() {
        let dice = Dice.dice(.d4, count: -1) - 3
        #expect(dice.average == -6)
    }

    @Test
    func `average rounds down after subtracting modifier from sum of dice`() {
        let dice = Dice.dice(.d8, count: 1) + .dice(.d6, count: 1) + .dice(.d4, count: 1) - 12
        #expect(dice.average == -2)
    }

    @Test
    func `average rounds down only the whole notation`() {
        let dice = Dice.fixed(7) / 2 + .dice(.d6)
        #expect(dice.average == 7)
    }

    @Test
    func `average is sum of modifiers`() {
        let dice = Dice.fixed(10) + 6
        #expect(dice.average == 16)
    }

    @Test
    func `average subtracts negative modifier`() {
        let dice = Dice.fixed(10) - 6
        #expect(dice.average == 4)
    }

    @Test
    func `average is sum of die and modifier`() {
        let dice = Dice.dice(.d6, count: 2) + 10
        #expect(dice.average == 17)
    }

    @Test
    func `range is die range`() {
        let dice = Dice.dice(.d6, count: 2)
        #expect(dice.range == 2...12)
    }

    @Test
    func `range is negative die range`() {
        let dice = Dice.dice(.d6, count: -2)
        #expect(dice.range == -12 ... -2)
    }

    @Test
    func `range is modifier value`() {
        let dice = Dice.fixed(10)
        #expect(dice.range == 10...10)
    }

    @Test
    func `range is negative modifier value`() {
        let dice = Dice.fixed(-10)
        #expect(dice.range == -10 ... -10)
    }

    @Test
    func `range is sum of dice ranges`() {
        let dice = Dice.dice(.d6, count: 4) + .dice(.d8, count: 2)
        #expect(dice.range == 6...40)
    }

    @Test
    func `range subtracts die`() {
        let dice = Dice.dice(.d6, count: 4) - .dice(.d8, count: 2)
        #expect(dice.range == -12...22)
    }

    @Test
    func `range is sum of modifiers`() {
        let dice = Dice.fixed(10) + 6
        #expect(dice.range == 16...16)
    }

    @Test
    func `range subtracts negative modifier`() {
        let dice = Dice.fixed(10) - 6
        #expect(dice.range == 4...4)
    }

    @Test
    func `range is sum of die and modifier`() {
        let dice = Dice.dice(.d6, count: 2) + 10
        #expect(dice.range == 12...22)
    }

    @Test(arguments: Die.allCases)
    func `roll()`(die: Die) {
        for _ in 0..<100 {
            let dice = Dice(die, count: .random(in: 1...20), modifier: .random(in: 1...20))
            #expect(dice.range.contains(dice.roll()))
        }
    }

    @Test(arguments: Die.allCases)
    func `roll() with negative count`(die: Die) {
        for _ in 0..<100 {
            let dice = Dice(die, count: .random(in: -20 ... -1), modifier: .random(in: 1...20))
            #expect(dice.range.contains(dice.roll()))
        }
    }

    @Test(arguments: Die.allCases)
    func `roll() with negative modifier`(die: Die) {
        for _ in 0..<100 {
            let dice = Dice(die, count: .random(in: 1...20), modifier: .random(in: -20 ... -1))
            #expect(dice.range.contains(dice.roll()))
        }
    }

    @Test
    func `roll() with die added`() {
        let dice = Dice.dice(.d6, count: 4) + .dice(.d8, count: 2)
        #expect(dice.range.contains(dice.roll()))
    }

    @Test
    func `roll() with die subtracted`() {
        let dice = Dice.dice(.d6, count: 4) - .dice(.d8, count: 2)
        #expect(dice.range.contains(dice.roll()))
    }

    struct CheatingRandomNumberGenerator: RandomNumberGenerator {
        mutating func next() -> UInt64 {
            UInt64.max
        }
    }

    @Test(arguments: Die.allCases)
    func `roll(using:)`(die: Die) {
        var generator = CheatingRandomNumberGenerator()
        let dice = Dice.dice(die, count: 2) + 4
        #expect(dice.roll(using: &generator) == die.sides * 2 + 4)
    }

    struct WheatonRandomNumberGenerator: RandomNumberGenerator {
        mutating func next() -> UInt64 {
            1
        }
    }

    @Test
    func `roll(using:) rolls each die`() {
        var generator = WheatonRandomNumberGenerator()
        let dice = Dice.dice(.d6, count: 12) + .dice(.d8, count: 8)
        #expect(dice.roll(using: &generator) == 20)
    }

    @Test
    func `roll(using:) rolls each die with die subtracted`() {
        var generator = WheatonRandomNumberGenerator()
        let dice = Dice.dice(.d6, count: 12) - .dice(.d8, count: 8) + 3
        #expect(dice.roll(using: &generator) == 7)
    }

    @Test(arguments: Die.allCases)
    func `roll(using:) with negative count`(die: Die) {
        var generator = CheatingRandomNumberGenerator()
        #expect(Dice.dice(die, count: -2).roll(using: &generator) == -die.sides * 2)
    }

    @Test
    func `roll(using:) with number only`() {
        var generator = CheatingRandomNumberGenerator()
        #expect(Dice.fixed(4).roll(using: &generator) == 4)
    }

    @Test(arguments: Die.allCases)
    func `roll(using:) rolls each die of each size with negative count`(die: Die) {
        var generator = WheatonRandomNumberGenerator()
        #expect(Dice.dice(die, count: -20).roll(using: &generator) == -20)
    }

    @Test
    func `range of dice with a count of dice`() {
        let dice = Dice.dice(.d6, count: .dice(.d4) + 1)
        #expect(dice.range == 2...30)
    }

    @Test
    func `range subtracts sum in parentheses`() {
        let dice: Dice = 10 - (.dice(.d6) + 1)
        #expect(dice.range == 3...8)
    }

    @Test
    func `roll(using:) rolls the count of dice`() {
        var generator = CheatingRandomNumberGenerator()
        let dice = Dice.dice(.d6, count: .dice(.d4))
        #expect(dice.roll(using: &generator) == 24)
    }

    @Test
    func `average of product uses exact average of dice`() {
        let dice = Dice.dice(.d6) * 10
        #expect(dice.average == 35)
    }

    @Test
    func `average of quotient rounds down`() {
        let dice = Dice.dice(.d6) / 2
        #expect(dice.average == 1)
    }

    static let distributionAverages: [(Dice, Int)] = [
        (10 / .dice(.d4), 5),
        (10 / (.dice(.d4) - 2), 1),
        (10 / (.dice(.d4) / 2 - 1), 2),
        (60 / .dice(.d20, count: 2, selection: .keepHighest(1)), 5),
        (.function(.ceiling, .dice(.d10) / 4), 1),
        (.function(.ceiling, .dice(.d6, count: 4, selection: .dropLowest(1)) / 2), 6),
        (.dice(.d6, count: .dice(.d4)), 8),
        (.dice(.d6, count: .dice(.d4) / 2), 3),
        (.dice(.d6, count: .dice(.d4), selection: .keepHighest(1)), 4),
    ]

    @Test(arguments: distributionAverages)
    func `average uses the chance of each value`(dice: Dice, average: Int) {
        #expect(dice.average == average)
    }

    @Test
    func `average estimates with too many dice`() {
        let dice = 1_000_000 / Dice.dice(.d100, count: 100)
        #expect(dice.average == 198)
    }

    @Test
    func `average of product by decimal`() {
        let dice = Dice.fixed(15) * 7.5
        #expect(dice.average == 112)
    }

    @Test
    func `average rounds count of dice towards zero`() {
        let dice = Dice.dice(.d6, count: 2.5)
        #expect(dice.average == 7)
    }

    @Test
    func `average rounds negative count of dice towards zero`() {
        let dice = Dice.dice(.d6, count: -2.5)
        #expect(dice.average == -7)
    }

    @Test
    func `range of product`() {
        let dice = (Dice.dice(.d6) + 1) * 10
        #expect(dice.range == 20...70)
    }

    @Test
    func `range of product by negative number`() {
        let dice = Dice.dice(.d6) * -2
        #expect(dice.range == -12 ... -2)
    }

    @Test
    func `range of product of dice`() {
        let dice = Dice.dice(.d10) * .dice(.d10)
        #expect(dice.range == 1...100)
    }

    @Test
    func `range of quotient rounds towards zero`() {
        let dice = Dice.dice(.d8, count: 2) / 4
        #expect(dice.range == 0...4)
    }

    @Test
    func `range of quotient by divisor that may be zero`() {
        let dice = 12 / (Dice.dice(.d4) - 2)
        #expect(dice.range == -12...12)
    }

    @Test
    func `range of quotient by divisor that may be a fraction`() {
        let dice = 10 / (Dice.dice(.d4) / 2 - 1)
        #expect(dice.range == -20...20)
    }

    @Test
    func `range of quotient by divisor that skips the numbers nearest zero`() {
        let dice = 12 / (Dice.dice(.d3) * 4 - 8)
        #expect(dice.range == -3...3)
    }

    @Test
    func `roll(using:) multiplies`() {
        var generator = CheatingRandomNumberGenerator()
        let dice = (Dice.dice(.d6) + 1) * 10
        #expect(dice.roll(using: &generator) == 70)
    }

    @Test
    func `roll(using:) divides and rounds towards zero`() {
        var generator = CheatingRandomNumberGenerator()
        let dice = Dice.dice(.d6) / 4
        #expect(dice.roll(using: &generator) == 1)
    }

    @Test
    func `roll(using:) gives zero when dividing by zero`() {
        var generator = CheatingRandomNumberGenerator()
        let dice = Dice.dice(.d6) / (Dice.dice(.d4) - 4)
        #expect(dice.roll(using: &generator) == 0)
    }

    static let functionAverages: [(Dice.Function, Int)] = [
        (.ceiling, 2),
        (.floor, 1),
        (.round, 2),
    ]

    @Test(arguments: functionAverages)
    func `average applies function to exact average`(function: Dice.Function, average: Int) {
        let dice = Dice.function(function, .dice(.d6) / 2)
        #expect(dice.average == average)
    }

    static let functionRanges: [(Dice.Function, ClosedRange<Int>)] = [
        (.ceiling, 1...3),
        (.floor, 0...2),
        (.round, 0...3),
    ]

    @Test(arguments: functionRanges)
    func `range applies function to bounds`(function: Dice.Function, range: ClosedRange<Int>) {
        let dice = Dice.function(function, .dice(.d10) / 4)
        #expect(dice.range == range)
    }

    static let functionRolls: [(Dice.Function, Int)] = [
        (.ceiling, 3),
        (.floor, 2),
        (.round, 3),
    ]

    @Test(arguments: functionRolls)
    func `roll(using:) applies function`(function: Dice.Function, roll: Int) {
        var generator = CheatingRandomNumberGenerator()
        let dice = Dice.function(function, .dice(.d10) / 4)
        #expect(dice.roll(using: &generator) == roll)
    }

    @Test
    func `average counts variable as zero`() {
        let dice = Dice.dice(.d8) + 3 + .variable(.summonSpellLevel)
        #expect(dice.average == 7)
    }

    @Test
    func `average counts prompt as its default value`() {
        let prompt = Dice.Prompt(title: "Enter a Modifier", defaultValue: 10)
        let dice = Dice.dice(.d8) + .variable(.prompt(prompt))
        #expect(dice.average == 14)
    }

    @Test
    func `range counts variable as zero`() {
        let dice = Dice.dice(.d8) + 3 + .variable(.summonSpellLevel)
        #expect(dice.range == 4...11)
    }

    @Test
    func `roll(using:) counts variable as zero`() {
        var generator = CheatingRandomNumberGenerator()
        let dice = Dice.dice(.d8) + 3 + .variable(.summonSpellLevel)
        #expect(dice.roll(using: &generator) == 11)
    }

    @Test
    func `roll(using:) rolls resolved count of dice`() {
        var generator = CheatingRandomNumberGenerator()
        let dice = Dice.dice(.d4, count: .variable(.summonSpellLevel) - 4) + 3
        #expect(dice.resolving([.summonSpellLevel: 6]).roll(using: &generator) == 11)
    }

    static let selectionAverages: [(Dice, Int)] = [
        (.dice(.d20, count: 2, selection: .dropHighest(1)), 7),
        (.dice(.d20, count: 2, selection: .dropLowest(1)), 13),
        (.dice(.d20, count: 2, selection: .keepHighest(1)), 13),
        (.dice(.d20, count: 2, selection: .keepLowest(1)), 7),
        (.dice(.d6, count: 4, selection: .dropLowest(1)), 12),
        (.dice(.d6, count: 4, selection: .keepHighest(3)), 12),
        (.dice(.d6, count: 3, selection: .keepLowest(2)), 5),
        (.dice(.d8, count: 3, selection: .dropHighest(1)), 7),
        (.dice(.d20, count: -2, selection: .keepHighest(1)), -14),
        (.dice(.d20, count: 2, selection: .keepHighest(1)) + 5, 18),
        (.dice(.d6, count: 4, selection: .keepHighest(3)) + .dice(.d6, count: 4, selection: .keepLowest(1)), 14),
    ]

    @Test(arguments: selectionAverages)
    func `average of selection is average of dice kept`(dice: Dice, average: Int) {
        #expect(dice.average == average)
    }

    @Test
    func `average of selection of every die is average of dice`() {
        #expect(Dice.dice(.d6, count: 2, selection: .keepHighest(5)).average == 7)
        #expect(Dice.dice(.d6, count: 2, selection: .dropLowest(0)).average == 7)
    }

    @Test
    func `average of selection of no dice is zero`() {
        #expect(Dice.dice(.d6, count: 2, selection: .keepHighest(0)).average == 0)
        #expect(Dice.dice(.d6, count: 2, selection: .dropLowest(5)).average == 0)
    }

    static let selectionRanges: [(Dice, ClosedRange<Int>)] = [
        (.dice(.d20, count: 2, selection: .dropHighest(1)), 1...20),
        (.dice(.d20, count: 2, selection: .keepHighest(1)), 1...20),
        (.dice(.d6, count: 4, selection: .dropLowest(1)), 3...18),
        (.dice(.d6, count: 4, selection: .keepLowest(3)), 3...18),
        (.dice(.d6, count: 2, selection: .keepHighest(5)), 2...12),
        (.dice(.d6, count: 2, selection: .dropLowest(5)), 0...0),
        (.dice(.d20, count: -2, selection: .keepHighest(1)), -20...(-1)),
        (.dice(.d6, count: .dice(.d4), selection: .dropLowest(1)), 0...18),
    ]

    @Test(arguments: selectionRanges)
    func `range of selection is range of dice kept`(dice: Dice, range: ClosedRange<Int>) {
        #expect(dice.range == range)
    }

    struct AlternatingRandomNumberGenerator: RandomNumberGenerator {
        var isHighest = false

        mutating func next() -> UInt64 {
            isHighest.toggle()
            return isHighest ? UInt64.max : 1
        }
    }

    static let selectionRolls: [(Dice, Int)] = [
        (.dice(.d6, count: 4), 14),
        (.dice(.d6, count: 4, selection: .dropHighest(1)), 8),
        (.dice(.d6, count: 4, selection: .dropLowest(1)), 13),
        (.dice(.d6, count: 4, selection: .keepHighest(1)), 6),
        (.dice(.d6, count: 4, selection: .keepHighest(3)), 13),
        (.dice(.d6, count: 4, selection: .keepLowest(1)), 1),
        (.dice(.d6, count: 4, selection: .keepLowest(3)), 8),
        (.dice(.d20, count: 2, selection: .keepHighest(1)), 20),
        (.dice(.d20, count: 2, selection: .keepLowest(1)), 1),
        (.dice(.d20, count: -2, selection: .keepHighest(1)), -20),
        (.dice(.d6, count: 2, selection: .keepHighest(5)), 7),
        (.dice(.d6, count: 2, selection: .dropLowest(5)), 0),
    ]

    @Test(arguments: selectionRolls)
    func `roll(using:) adds only the dice kept`(dice: Dice, roll: Int) {
        var generator = AlternatingRandomNumberGenerator()
        #expect(dice.roll(using: &generator) == roll)
    }
}

struct DiceStringTests {
    @Test
    func `string returns die only`() {
        let dice = Dice.dice(.d6, count: 4)
        #expect(dice.string == "4d6")
    }

    @Test
    func `string returns die of negative count only`() {
        let dice = Dice.dice(.d6, count: -4)
        #expect(dice.string == "-4d6")
    }

    @Test
    func `string returns modifier only`() {
        let dice = Dice.fixed(10)
        #expect(dice.string == "10")
    }

    @Test
    func `string returns negative modifier only`() {
        let dice = Dice.fixed(-10)
        #expect(dice.string == "-10")
    }

    @Test
    func `string returns mixed dice and modifiers`() {
        let dice = Dice.dice(.d6, count: 4) - .dice(.d8, count: 2) + 10 - 3
        #expect(dice.string == "4d6 - 2d8 + 10 - 3")
    }

    @Test
    func `string returns large values without grouping`() {
        let dice = Dice.dice(.d6, count: 1000) + 1000
        #expect(dice.string == "1000d6 + 1000")
    }

    static let grouped: [(Dice, String)] = [
        (10 - (.dice(.d6) + 1), "10 - (1d6 + 1)"),
        (10 - (.dice(.d6) - 1), "10 - (1d6 - 1)"),
        (10 + (.dice(.d6) - 1), "10 + (1d6 - 1)"),
        (.dice(.d6, count: .dice(.d4) + 1), "(1d4 + 1)d6"),
        (.dice(.d6, count: .dice(.d4)), "(1d4)d6"),
        (.dice(.d8) + .dice(.d6, count: .dice(.d4)), "1d8 + (1d4)d6"),
    ]

    @Test(arguments: grouped)
    func `string keeps grouping in parentheses`(dice: Dice, string: String) {
        #expect(dice.string == string)
    }

    @Test
    func `string of signed term after operator is parsed back`() {
        let dice = Dice.dice(.d6, count: 4) + .fixed(-2)
        #expect(dice.string == "4d6 + -2")
        #expect(Dice(string: dice.string) == dice)
    }

    static let products: [(Dice, String)] = [
        (.dice(.d6) * 10, "1d6 × 10"),
        (.dice(.d10, count: 2) * 1000, "2d10 × 1000"),
        ((.dice(.d6) + 1) * 10, "(1d6 + 1) × 10"),
        (.dice(.d6) + 1 * 10, "1d6 + 1 × 10"),
        (.dice(.d10) * .dice(.d10), "1d10 × 1d10"),
        (.dice(.d8, count: 2) / 2, "2d8 / 2"),
        (.dice(.d8) / (.dice(.d4) * 2), "1d8 / (1d4 × 2)"),
        (.dice(.d8) / .dice(.d4) * 2, "1d8 / 1d4 × 2"),
        (.dice(.d8) - .dice(.d4) * 2, "1d8 - 1d4 × 2"),
        (.dice(.d20) * 7.5, "1d20 × 7.5"),
        (.dice(.d6) * -2, "1d6 × -2"),
    ]

    @Test(arguments: products)
    func `string returns products and quotients`(dice: Dice, string: String) {
        #expect(dice.string == string)
    }

    static let functions: [(Dice, String)] = [
        (.function(.ceiling, .dice(.d6) / 2), "ceil(1d6 / 2)"),
        (.function(.floor, .dice(.d6) / 2), "floor(1d6 / 2)"),
        (.function(.round, .dice(.d6) / 2), "round(1d6 / 2)"),
        (.function(.ceiling, .dice(.d6) / 2) + 1, "ceil(1d6 / 2) + 1"),
        (.function(.ceiling, .dice(.d6) / 2) * 10, "ceil(1d6 / 2) × 10"),
        (.dice(.d6, count: .function(.ceiling, .dice(.d4) / 2)), "(ceil(1d4 / 2))d6"),
    ]

    @Test(arguments: functions)
    func `string returns functions`(dice: Dice, string: String) {
        #expect(dice.string == string)
    }

    static let variables: [(Dice, String)] = [
        (.dice(.d10) + .variable(.proficiencyBonus), "1d10 + PB"),
        (.dice(.d8) + 3 + .variable(.summonSpellLevel), "1d8 + 3 + summonSpellLevel"),
        (.dice(.d4, count: .variable(.summonSpellLevel) - 4) + 3, "(summonSpellLevel - 4)d4 + 3"),
        (.dice(.d6) + .variable(.summonClassLevel), "1d6 + summonClassLevel"),
        (.dice(.d8) + .variable(.spellcastingModifier), "1d8 + {{spellcasting_mod}}"),
        (.variable(.spellcastingModifier), "{{spellcasting_mod}}"),
        (.dice(.d4, count: .variable(.proficiencyBonus)), "(PB)d4"),
        (
            .dice(.d100) + .variable(.prompt(Dice.Prompt(title: "Enter a Modifier", defaultValue: 10))),
            "1d100 + #$prompt_number:title=Enter a Modifier,default=10$#",
        ),
        (
            .function(.ceiling, .variable(.prompt(Dice.Prompt(title: "Enter a Size"))) / 10),
            "ceil(#$prompt_number:title=Enter a Size$# / 10)",
        ),
        (
            .variable(.prompt(Dice.Prompt(title: "Enter Strength Score"))) * 7.5,
            "#$prompt_number:title=Enter Strength Score$# × 7.5",
        ),
    ]

    @Test(arguments: variables)
    func `string returns variables`(dice: Dice, string: String) {
        #expect(dice.string == string)
    }

    @Test
    func `string returns prompt with all options`() {
        let prompt = Dice.Prompt(title: "Enter +2", defaultValue: 0, minimum: 0, maximum: 2)
        let dice = Dice.dice(.d6) + .variable(.prompt(prompt))
        #expect(dice.string == "1d6 + #$prompt_number:title=Enter +2,default=0,min=0,max=2$#")
    }

    static let selections: [(Dice, String)] = [
        (.dice(.d20, count: 2, selection: .dropHighest(1)), "2d20dh1"),
        (.dice(.d6, count: 4, selection: .dropLowest(1)), "4d6dl1"),
        (.dice(.d20, count: 2, selection: .keepHighest(1)), "2d20kh1"),
        (.dice(.d20, count: 2, selection: .keepLowest(1)), "2d20kl1"),
        (.dice(.d6, count: 4, selection: .keepHighest(3)) + 2, "4d6kh3 + 2"),
        (.dice(.d6, count: .variable(.proficiencyBonus), selection: .dropLowest(1)), "(PB)d6dl1"),
    ]

    @Test(arguments: selections)
    func `string returns selection`(dice: Dice, string: String) {
        #expect(dice.string == string)
        #expect(Dice(string: string) == dice)
    }
}

struct DiceVariablesTests {
    @Test
    func `variables is empty without variables`() {
        let dice = Dice.dice(.d8) + 3
        #expect(dice.variables.isEmpty)
    }

    @Test
    func `variables returns each variable once`() {
        let prompt = Dice.Prompt(title: "Enter a Modifier")
        let dice = Dice.dice(.d4, count: .variable(.summonSpellLevel) - 4)
            + .function(.ceiling, .variable(.proficiencyBonus) / 2)
            + .variable(.summonSpellLevel)
            + .variable(.prompt(prompt))
        #expect(dice.variables == [.proficiencyBonus, .prompt(prompt), .summonSpellLevel])
    }

    @Test
    func `resolving(_:) replaces variables with numbers`() {
        let dice = Dice.dice(.d4, count: .variable(.summonSpellLevel) - 4)
            + .function(.ceiling, .variable(.proficiencyBonus) / 2)
        let resolved: Dice = .dice(.d4, count: 6 - 4) + .function(.ceiling, 3 / 2)
        #expect(dice.resolving([.proficiencyBonus: 3, .summonSpellLevel: 6]) == resolved)
    }

    @Test
    func `resolving(_:) leaves variables without a value`() {
        let dice = Dice.dice(.d8) + .variable(.proficiencyBonus) + .variable(.summonSpellLevel)
        #expect(dice.resolving([.summonSpellLevel: 6])
            == .dice(.d8) + .variable(.proficiencyBonus) + 6)
    }

    @Test
    func `resolving(_:) keeps selection`() {
        let dice = Dice.dice(.d6, count: .variable(.proficiencyBonus), selection: .dropLowest(1))
        let resolved: Dice = dice.resolving([.proficiencyBonus: 4])
        #expect(resolved == .dice(.d6, count: 4, selection: .dropLowest(1)))
    }
}
