//
//  Creature+CopyVariablesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct CreatureCopyVariablesTests {
    @Test
    func `copyVariables holds the creature's values`() {
        let creature = Creature(name: "Dire Wolf",
                                source: "XMM",
                                size: [.large, .huge],
                                type: [.beast],
                                abilities: [.strength: 17,
                                            .dexterity: 15,
                                            .constitution: 15,
                                            .intelligence: 3,
                                            .wisdom: 12,
                                            .charisma: 7],
                                challenge: 1)
        #expect(creature.copyVariables == CopyVariables(name: "Dire Wolf",
                                                        shortName: "the dire wolf",
                                                        proficiencyBonus: 2,
                                                        abilityModifiers: [.strength: 3,
                                                                           .dexterity: 2,
                                                                           .constitution: 2,
                                                                           .intelligence: -4,
                                                                           .wisdom: 1,
                                                                           .charisma: -2],
                                                        weaponDiceMultiplier: 2))
    }

    @Test
    func `copyVariables counts a special proficiency bonus as 0`() {
        let creature = Creature(name: "Wolf",
                                source: "XMM",
                                size: [.medium],
                                type: [.beast],
                                challenge: .init(1, proficiencyBonus: "2 + 1 for each year since death"))
        #expect(creature.copyVariables.proficiencyBonus == 0)
        #expect(creature.copyVariables.abilityModifiers == [:])
        #expect(creature.copyVariables.weaponDiceMultiplier == 1)
    }
}
