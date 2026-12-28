//
//  Creature+DiceTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import Testing
@testable import FifthEdition

struct CreatureDiceTests {
    static let creature = Creature(name: "Zombie Kitten",
                                   source: "XMM",
                                   type: [.undead],
                                   abilities: [.intelligence: 16],
                                   challenge: .init(5, proficiencyBonus: 3))

    /// Rolls and the dice expected for each, typed here to spare the compiler from inferring them.
    private static let expectedDice: [(MarkupRoll, Dice)] = [
        (MarkupRoll.d20(.modifier(-4), name: nil), .d20 - 4),
        (MarkupRoll.hit(.modifier(5), name: nil), .d20 + 5),
        (MarkupRoll.initiative(.modifier(2)), .d20 + 2),
        (MarkupRoll.savingThrow(ability: .strength, modifier: .modifier(5), name: nil), .d20 + 5),
        (MarkupRoll.skillCheck(skill: .animalHandling, modifier: .modifier(5), name: nil), .d20 + 5),
        (MarkupRoll.abilityCheck(ability: .strength, score: 20, name: nil), .d20 + 5),
        (MarkupRoll.abilityCheck(ability: .strength, score: 7, name: nil), .d20 - 2),
        (MarkupRoll.chance(50, name: nil, success: nil, failure: nil), .dice(.d100)),
        (MarkupRoll.coinFlip(name: nil, success: nil, failure: nil), .dice(.d2)),
        (MarkupRoll.recharge(5), .dice(.d6)),
        (MarkupRoll.hitPoints(19 * .d12 + 133, given: nil), 19 * .d12 + 133),
        (MarkupRoll.hitPoints(19 * .d12 + 133, given: 128), 19 * .d12 + 133),
        (MarkupRoll.damage(.dice(2 * .d6 + 3), name: nil, type: "fire"), 2 * .d6 + 3),
        (MarkupRoll.dice(.dice(.dice(.d8)), name: nil), .dice(.d8)),
        (MarkupRoll.autoDice(.dice(2 * .d10 + 2), name: nil), 2 * .d10 + 2),
    ]

    @Test
    func `diceVariables has proficiency bonus`() {
        #expect(Self.creature.diceVariables == [.proficiencyBonus: 3])
    }

    @Test
    func `diceVariables is empty without proficiency bonus`() {
        let creature = Creature(name: "Zombie Kitten", source: "XMM", type: [.undead])
        #expect(creature.diceVariables == [:])
    }

    @Test
    func `diceVariables leaves out special proficiency bonus`() {
        let creature = Creature(name: "Zombie Kitten",
                                source: "XMM",
                                type: [.undead],
                                challenge: .init(1, proficiencyBonus: "2 + 1 for each year since death"))
        #expect(creature.diceVariables == [:])
    }

    @Test(arguments: expectedDice)
    func `dice(for:) returns dice`(roll: MarkupRoll, dice: Dice) {
        #expect(Self.creature.dice(for: roll) == dice)
    }

    @Test(arguments: [
        MarkupRoll.hit(.special("<$to_hit__str$>"), name: nil),
        .dice(.template("1d<$die$>"), name: nil),
        .dice(.alternatives([.dice(.d6), .dice(.d8)]), name: nil),
    ])
    func `dice(for:) returns nil for a template or alternatives`(roll: MarkupRoll) {
        #expect(Self.creature.dice(for: roll) == nil)
    }

    @Test
    func `dice(for:) replaces variables the creature has a value for`() throws {
        let roll = MarkupRoll.dice(.dice(.d8 + .variable(.proficiencyBonus)), name: nil)
        let dice = try #require(Self.creature.dice(for: roll))
        #expect(dice.variables == [])
        #expect(dice.range == 4...11)
    }

    @Test
    func `dice(for:) leaves other variables in the notation`() throws {
        let roll = MarkupRoll.dice(.dice(.d8 + .variable(.summonSpellLevel)), name: nil)
        let dice = try #require(Self.creature.dice(for: roll))
        #expect(dice.variables == [.summonSpellLevel])
    }

    @Test
    func `dice(for:) leaves the summoner's variables in spell attack`() throws {
        let dice = try #require(Self.creature.dice(for: .spellAttack))
        #expect(dice.variables == [.proficiencyBonus, .spellcastingModifier])
    }

    @Test
    func `dice(for:) returns nil for leveled dice`() {
        let leveled = MarkupLeveledDice(base: .dice(2 * .d6),
                                        increment: .dice(.d6),
                                        levels: [1, 3, 5],
                                        mode: .spellSlot)
        #expect(Self.creature.dice(for: .leveledDice(leveled)) == nil)
        #expect(Self.creature.dice(for: .leveledDamage(leveled)) == nil)
    }
}
