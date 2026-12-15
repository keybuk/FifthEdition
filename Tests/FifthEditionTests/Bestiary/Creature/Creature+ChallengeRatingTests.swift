//
//  Creature+ChallengeRatingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

import Testing
@testable import FifthEdition

struct CreatureProficiencyBonusTests {
    @Test
    func `proficiencyBonus returns proficiency bonus`() {
        let creature = Creature(name: "Zombie Kitten",
                                source: "XMM",
                                type: [.undead],
                                challenge: .init(1, proficiencyBonus: 3))
        #expect(creature.proficiencyBonus == .bonus(3))
    }

    @Test
    func `proficiencyBonus returns special proficiency bonus`() {
        let creature = Creature(name: "Zombie Kitten",
                                source: "XMM",
                                type: [.undead],
                                challenge: .init(1, proficiencyBonus: "2 + 1 for each year since death"))
        #expect(creature.proficiencyBonus == .special("2 + 1 for each year since death"))
    }

    @Test
    func `proficiencyBonus returns proficiency bonus from challenge rating`() {
        let creature = Creature(name: "Zombie Kitten",
                                source: "XMM",
                                type: [.undead],
                                challenge: 1)
        #expect(creature.proficiencyBonus == .bonus(2))
    }

    @Test
    func `proficiencyBonus returns nil if no proficiency bonus and special challenge rating`() {
        let creature = Creature(name: "Zombie Kitten",
                                source: "XMM",
                                type: [.undead],
                                challenge: "1 for each each year since death")
        #expect(creature.proficiencyBonus == nil)
    }

    @Test
    func `proficiencyBonus returns nil if no proficiency bonus or challenge rating`() {
        let creature = Creature(name: "Zombie Kitten",
                                source: "XMM",
                                type: [.undead])
        #expect(creature.proficiencyBonus == nil)
    }
}
