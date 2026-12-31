//
//  FluffProviding+FluffTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import Testing
@testable import FifthEdition

struct FluffProvidingFluffTests {
    /// Fluff of a goblin.
    static let goblin = Fluff<Creature>(name: "Goblin", source: "MM", entries: ["Goblins are small."])

    /// Fluff of a hobgoblin.
    static let hobgoblin = Fluff<Creature>(name: "Hobgoblin", source: "MM", entries: ["Hobgoblins aren't."])

    /// Fluff to look in.
    static let fluff = [goblin.identifier: goblin, hobgoblin.identifier: hobgoblin]

    @Test
    func `Content has the fluff with its own identifier`() {
        let creature = Creature(name: "Goblin", source: "MM", versionOf: "Hobgoblin|MM")
        #expect(creature.fluff(from: Self.fluff) == Self.goblin)
    }

    @Test
    func `Version has the fluff of what it is a version of`() {
        let creature = Creature(name: "Goblin Archer", source: "MM", versionOf: "Goblin|MM")
        #expect(creature.fluff(from: Self.fluff) == Self.goblin)
    }

    @Test
    func `Content with no fluff has none`() {
        #expect(Creature(name: "Tarrasque", source: "MM").fluff(from: Self.fluff) == nil)
    }
}
