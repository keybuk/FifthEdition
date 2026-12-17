//
//  Creature+TraitsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import Testing
@testable import FifthEdition

struct CreatureSortedTraitsTests {
    /// Returns a creature with traits.
    /// - Parameters:
    ///   - trait: Traits of the creature.
    ///   - spellcasting: Spellcasting of the creature.
    /// - Returns: Creature to test.
    private func creature(trait: [Creature.Trait], spellcasting: [Spellcasting] = []) -> Creature {
        Creature(name: "Blink Dog",
                 source: "XMM",
                 size: [.medium],
                 type: [.fey],
                 spellcasting: spellcasting,
                 trait: trait)
    }

    /// Returns the entry that a trait is displayed as.
    /// - Parameter name: Name of the trait.
    /// - Returns: Block of entries with the name.
    private func entry(_ name: String) -> Entry {
        .entries(.init(name: name, entries: ["Text."]))
    }

    @Test
    func `sortedTraits orders traits by name`() {
        let creature = creature(trait: [
            .init("Pack Tactics", entries: ["Text."]),
            .init("Amphibious", entries: ["Text."]),
            .init("keen Smell", entries: ["Text."]),
        ])
        #expect(creature.sortedTraits == [entry("Amphibious"), entry("keen Smell"), entry("Pack Tactics")])
    }

    @Test
    func `sortedTraits places traits with a sort order first`() {
        let creature = creature(trait: [
            .init("Amphibious", entries: ["Text."]),
            .init("Second", entries: ["Text."], sort: 2),
            .init("First", entries: ["Text."], sort: 1),
        ])
        #expect(creature.sortedTraits == [entry("First"), entry("Second"), entry("Amphibious")])
    }

    @Test
    func `sortedTraits places named traits before the rest in their order`() {
        let creature = creature(trait: [
            .init("Amphibious", entries: ["Text."]),
            .init("Shapechanger", entries: ["Text."]),
            .init("Special Equipment", entries: ["Text."]),
        ])
        #expect(creature.sortedTraits == [entry("Special Equipment"), entry("Shapechanger"), entry("Amphibious")])
    }

    @Test
    func `sortedTraits places traits of one form last`() {
        let creature = creature(trait: [
            .init("Keen Smell (Wolf Form Only)", entries: ["Text."]),
            .init("Pack Tactics", entries: ["Text."]),
        ])
        #expect(creature.sortedTraits == [entry("Pack Tactics"), entry("Keen Smell (Wolf Form Only)")])
    }

    @Test
    func `sortedTraits includes spellcasting displayed as a trait`() {
        let traitSpellcasting = Spellcasting("Innate Spellcasting")
        let actionSpellcasting = Spellcasting("Spellcasting", section: .action)
        let creature = creature(
            trait: [
                .init("Pack Tactics", entries: ["Text."]),
                .init("Amphibious", entries: ["Text."]),
            ],
            spellcasting: [actionSpellcasting, traitSpellcasting],
        )
        #expect(creature.sortedTraits == [
            entry("Amphibious"),
            .spellcasting(traitSpellcasting),
            entry("Pack Tactics"),
        ])
    }

    @Test
    func `sortedTraits keeps the order of traits with the same name`() {
        let creature = creature(trait: [
            .init("Amphibious", entries: ["First."]),
            .init("Amphibious", entries: ["Second."]),
        ])
        #expect(creature.sortedTraits == [
            .entries(.init(name: "Amphibious", entries: ["First."])),
            .entries(.init(name: "Amphibious", entries: ["Second."])),
        ])
    }
}
