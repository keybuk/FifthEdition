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
}
