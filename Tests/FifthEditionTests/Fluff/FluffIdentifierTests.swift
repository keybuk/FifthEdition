//
//  FluffIdentifierTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import Testing
@testable import FifthEdition

struct FluffIdentifierTests {
    @Test
    func `Case is not significant`() {
        let identifier = FluffIdentifier("Berserker", parent: "Barbarian|XPHB", source: "XPHB")
        let lowercased = FluffIdentifier("berserker", parent: "barbarian|xphb", source: "xphb")
        #expect(identifier == lowercased)
        #expect(Set([identifier, lowercased]).count == 1)
    }

    @Test
    func `Subclasses of different classes are different`() {
        let identifier = FluffIdentifier("Order of Scribes", parent: "Wizard|PHB", source: "TCE")
        #expect(identifier != FluffIdentifier("Order of Scribes", parent: "Wizard|XPHB", source: "TCE"))
        #expect(identifier != FluffIdentifier("Order of Scribes", source: "TCE"))
    }

    @Test
    func uid() {
        #expect(FluffIdentifier("Goblin", source: "MM").uid == "Goblin|MM")
    }
}
