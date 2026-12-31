//
//  FluffProvidingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import Testing
@testable import FifthEdition

struct FluffProvidingTests {
    @Test
    func `Fluff of a creature is found by its own identifier`() {
        let creature = Creature(name: "Goblin", source: "MM")
        #expect(creature.fluffIdentifiers == [FluffIdentifier("Goblin", source: "MM")])
    }

    @Test
    func `Fluff of a version is also found by the creature it is a version of`() {
        let creature = Creature(name: "Shadow Mastiff Alpha", source: "MPMM", versionOf: "Shadow Mastiff|MPMM")
        #expect(creature.fluffIdentifiers == [
            FluffIdentifier("Shadow Mastiff Alpha", source: "MPMM"),
            FluffIdentifier("Shadow Mastiff", source: "MPMM"),
        ])
    }

    @Test
    func `Fluff of a subclass is found by its short name and class`() {
        let subclass = Subclass(
            name: "Path of the Berserker",
            shortName: "Berserker",
            source: "XPHB",
            versionOf: "Berserker|Barbarian|PHB|XPHB",
            characterClass: "Barbarian|XPHB",
        )
        #expect(subclass.fluffIdentifiers == ["Berserker|Barbarian|XPHB|XPHB", "Berserker|Barbarian|PHB|XPHB"])
    }

    @Test
    func `Fluff of a version of a class is also found by the class`() {
        let characterClass = CharacterClass(name: "Bard (Variant)", source: "HB", versionOf: "Bard|HB")
        #expect(characterClass.fluffIdentifiers == ["Bard (Variant)|HB", "Bard|HB"])
    }

    @Test
    func `Fluff of a spell is found by its name and source`() {
        let spell = Spell(
            name: "Fireball",
            source: "XPHB",
            level: 3,
            school: .evocation,
            castingTime: [ActivationTime(.action, number: 1)],
            range: EffectRange(.point, distance: .feet(150)),
            duration: [EffectDuration(.instant)],
            entries: [],
        )
        #expect(Spell.fluffEntity == .spellFluff)
        #expect(spell.fluffIdentifiers == ["Fireball|XPHB"])
    }
}
