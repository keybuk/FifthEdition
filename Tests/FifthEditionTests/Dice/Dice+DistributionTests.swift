//
//  Dice+DistributionTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct DiceDistributionTests {
    /// Returns the chance of each total of four d6, by going through every roll.
    /// - Parameter total: Returns the total of the dice, which are given lowest first.
    /// - Returns: Chance of each total.
    static func chances(ofFourDice total: ([Int]) -> Int) -> [Double: Double] {
        (0..<1296).reduce(into: [:]) { chances, index in
            let dice = [index % 6, index / 6 % 6, index / 36 % 6, index / 216].map { $0 + 1 }.sorted()
            chances[Double(total(dice)), default: 0] += 1 / 1296
        }
    }

    static let fourDice: [(Dice, [Double: Double])] = [
        (.dice(.d6, count: 4), chances(ofFourDice: { $0.reduce(0, +) })),
        (.dice(.d6, count: 4, selection: .dropHighest(1)), chances(ofFourDice: { $0.prefix(3).reduce(0, +) })),
        (.dice(.d6, count: 4, selection: .dropLowest(1)), chances(ofFourDice: { $0.suffix(3).reduce(0, +) })),
        (.dice(.d6, count: 4, selection: .keepHighest(2)), chances(ofFourDice: { $0.suffix(2).reduce(0, +) })),
        (.dice(.d6, count: 4, selection: .keepLowest(1)), chances(ofFourDice: { $0[0] })),
        (.dice(.d6, count: 4, selection: .keepHighest(5)), chances(ofFourDice: { $0.reduce(0, +) })),
        (.dice(.d6, count: 4, selection: .keepHighest(0)), [0: 1]),
    ]

    @Test(arguments: fourDice)
    func `Chances match those of every roll`(dice: Dice, expected: [Double: Double]) throws {
        let chances = try #require(dice.distribution).chances
        #expect(Set(chances.keys) == Set(expected.keys))
        for (value, chance) in expected {
            #expect(abs(chances[value, default: 0] - chance) < 1e-9)
        }
    }

    @Test
    func `Number without dice has one value`() {
        #expect((Dice.fixed(7) / 2).distribution?.chances == [3.5: 1])
    }

    @Test
    func `Variable has its default value`() {
        let prompt = Dice.Prompt(title: "Enter a Modifier", defaultValue: 10)
        #expect(Dice.variable(.prompt(prompt)).distribution?.chances == [10: 1])
        #expect(Dice.variable(.proficiencyBonus).distribution?.chances == [0: 1])
    }

    @Test
    func `Operation combines the values of each side`() {
        let dice = Dice.dice(.d2) * .dice(.d2)
        #expect(dice.distribution?.chances == [1: 0.25, 2: 0.5, 4: 0.25])
    }

    @Test
    func `Function combines the chances of values it makes the same`() {
        let dice = Dice.function(.ceiling, .dice(.d4) / 2)
        #expect(dice.distribution?.chances == [1: 0.5, 2: 0.5])
    }

    @Test
    func `Count of dice is rounded towards zero`() {
        let dice = Dice.dice(.d1, count: .dice(.d4) / 2)
        #expect(dice.distribution?.chances == [0: 0.25, 1: 0.5, 2: 0.25])
    }

    @Test
    func `Negative count of dice has negative values`() {
        #expect(Dice.dice(.d2, count: -2).distribution?.chances == [-2: 0.25, -3: 0.5, -4: 0.25])
    }

    @Test(arguments: [
        .dice(.d100, count: 100),
        .dice(.d20, count: 100, selection: .keepHighest(1)),
        .dice(.d6, count: 1e30),
        .dice(.d6, count: .dice(.d100, count: 100)),
        .dice(.d6, count: 100) * .dice(.d6, count: 100),
    ] as [Dice])
    func `Too many dice have no distribution`(dice: Dice) {
        #expect(dice.distribution == nil)
    }
}
