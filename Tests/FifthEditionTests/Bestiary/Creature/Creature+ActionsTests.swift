//
//  Creature+ActionsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import Testing
@testable import FifthEdition

struct CreatureSortedActionsTests {
    /// Action that is an attack.
    private let bite = Creature.Action("Bite", entries: ["{@atkr m} {@hit 5}, reach 5 ft. {@h}7 Piercing damage."])

    /// Another action that is an attack.
    private let claw = Creature.Action("Claw", entries: ["{@atkr m} {@hit 5}, reach 5 ft. {@h}5 Slashing damage."])

    /// Action that is not an attack, with a name early in the order.
    private let frighten = Creature.Action("Frightful Presence", entries: ["Each creature is frightened."])

    /// Action that is not an attack, with a name before the attacks in the order.
    private let multiattack = Creature.Action("Multiattack", entries: ["The dragon makes two Bite attacks."])

    /// Action that is not an attack, with a name late in the order.
    private let teleport = Creature.Action("Teleport", entries: ["The dragon teleports up to 30 feet."])

    /// Returns a creature with actions.
    /// - Parameters:
    ///   - spellcasting: Spellcasting of the creature.
    ///   - action: Actions of the creature.
    ///   - bonus: Bonus actions of the creature.
    ///   - reaction: Reactions of the creature.
    ///   - legendary: Legendary actions of the creature.
    ///   - mythic: Mythic actions of the creature.
    /// - Returns: Creature to test.
    private func creature(spellcasting: [Spellcasting] = [],
                          action: [Creature.Action] = [],
                          bonus: [Creature.Action] = [],
                          reaction: [Creature.Action] = [],
                          legendary: [Creature.Action] = [],
                          mythic: [Creature.Action] = []) -> Creature
    {
        Creature(name: "Adult Red Dragon",
                 source: "XMM",
                 size: [.huge],
                 type: [.dragon],
                 spellcasting: spellcasting,
                 action: action,
                 bonus: bonus,
                 reaction: reaction,
                 legendary: legendary,
                 mythic: mythic)
    }

    /// Returns the entry that an action is displayed as.
    /// - Parameter action: Action to display.
    /// - Returns: Block of entries with the name of the action.
    private func entry(_ action: Creature.Action) -> Entry {
        .entries(.init(name: action.name, entries: action.entries))
    }

    @Test
    func `sortedActions keeps the order of actions`() {
        let creature = creature(action: [teleport, bite, frighten])
        #expect(creature.sortedActions == [entry(teleport), entry(bite), entry(frighten)])
    }

    @Test
    func `sortedActions places spellcasting by name after the attacks`() {
        let spellcasting = Spellcasting("Spellcasting", section: .action)
        let creature = creature(spellcasting: [spellcasting], action: [multiattack, bite, frighten, teleport])
        #expect(creature.sortedActions == [
            entry(multiattack),
            entry(bite),
            entry(frighten),
            .spellcasting(spellcasting),
            entry(teleport),
        ])
    }

    @Test
    func `sortedActions places spellcasting last when no name follows it`() {
        let spellcasting = Spellcasting("Spellcasting", section: .action)
        let creature = creature(spellcasting: [spellcasting], action: [multiattack, bite, frighten])
        #expect(creature.sortedActions == [
            entry(multiattack),
            entry(bite),
            entry(frighten),
            .spellcasting(spellcasting),
        ])
    }

    @Test
    func `sortedActions does not place spellcasting before earlier attacks`() {
        let spellcasting = Spellcasting("Arcane Spellcasting", section: .action)
        let creature = creature(spellcasting: [spellcasting], action: [bite, claw, teleport])
        #expect(creature.sortedActions == [
            entry(bite),
            .spellcasting(spellcasting),
            entry(claw),
            entry(teleport),
        ])
    }

    @Test
    func `sortedActions places spellcasting by name without attacks`() {
        let spellcasting = Spellcasting("Spellcasting", section: .action)
        let creature = creature(spellcasting: [spellcasting], action: [frighten, teleport])
        #expect(creature.sortedActions == [entry(frighten), .spellcasting(spellcasting), entry(teleport)])
    }

    @Test
    func `sortedActions returns spellcasting without actions`() {
        let spellcasting = Spellcasting("Spellcasting", section: .action)
        let creature = creature(spellcasting: [spellcasting])
        #expect(creature.sortedActions == [.spellcasting(spellcasting)])
    }

    @Test
    func `sortedActions leaves out spellcasting of other sections`() {
        let creature = creature(
            spellcasting: [Spellcasting("Innate Spellcasting"), Spellcasting("Spellcasting", section: .bonus)],
            action: [bite],
        )
        #expect(creature.sortedActions == [entry(bite)])
    }

    @Test
    func `sortedBonusActions includes spellcasting displayed as a bonus action`() {
        let spellcasting = Spellcasting("Spellcasting", section: .bonus)
        let creature = creature(spellcasting: [spellcasting], bonus: [teleport])
        #expect(creature.sortedBonusActions == [.spellcasting(spellcasting), entry(teleport)])
    }

    @Test
    func `sortedReactions includes spellcasting displayed as a reaction`() {
        let spellcasting = Spellcasting("Spellcasting", section: .reaction)
        let creature = creature(spellcasting: [spellcasting], reaction: [teleport])
        #expect(creature.sortedReactions == [.spellcasting(spellcasting), entry(teleport)])
    }

    @Test
    func `sortedLegendaryActions includes spellcasting displayed as a legendary action`() {
        let spellcasting = Spellcasting("Spellcasting", section: .legendary)
        let creature = creature(spellcasting: [spellcasting], legendary: [teleport])
        #expect(creature.sortedLegendaryActions == [.spellcasting(spellcasting), entry(teleport)])
    }

    @Test
    func `sortedLegendaryActions returns item for spellcasting described by its header`() {
        let spellcasting = Spellcasting(
            "Cast a Spell",
            headerEntries: ["The dragon uses Spellcasting."],
            hidden: [.legendary],
            section: .legendary,
        )
        let creature = creature(spellcasting: [spellcasting], legendary: [teleport])
        #expect(creature.sortedLegendaryActions == [
            .item(.init(name: "Cast a Spell", entries: ["The dragon uses Spellcasting."])),
            entry(teleport),
        ])
    }

    @Test
    func `sortedMythicActions includes spellcasting displayed as a mythic action`() {
        let spellcasting = Spellcasting("Spellcasting", section: .mythic)
        let creature = creature(spellcasting: [spellcasting], mythic: [teleport])
        #expect(creature.sortedMythicActions == [.spellcasting(spellcasting), entry(teleport)])
    }
}
