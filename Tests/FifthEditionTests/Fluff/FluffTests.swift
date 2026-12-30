//
//  FluffTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import Testing
@testable import FifthEdition

struct FluffTests {
    @Test
    func `entity is that of the fluff of its content`() {
        #expect(Fluff<Creature>.entity == .creatureFluff)
    }

    @Test
    func `identifier has the name and source of the content`() {
        let fluff = Fluff<Creature>(name: "Goblin", source: "MM")
        #expect(fluff.identifier == FluffIdentifier("Goblin", source: "MM"))
    }

    @Test
    func `identifier has the short name and class of a subclass`() {
        // The content doesn't matter to the identifier.
        let fluff = Fluff<Creature>(
            name: "Path of the Berserker",
            shortName: "Berserker",
            source: "XPHB",
            parent: "Barbarian|XPHB",
        )
        #expect(fluff.identifier == FluffIdentifier("Berserker", parent: "Barbarian|XPHB", source: "XPHB"))
    }
}
