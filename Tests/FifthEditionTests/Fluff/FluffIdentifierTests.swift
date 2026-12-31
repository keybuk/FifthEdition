//
//  FluffIdentifierTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import Testing
@testable import FifthEdition

struct FluffIdentifierTests {
    @Test(arguments: [
        ("Goblin|MM", FluffIdentifier("Goblin", source: "MM")),
        ("Berserker|Barbarian|PHB|XPHB", FluffIdentifier("Berserker", parent: "Barbarian|PHB", source: "XPHB")),
    ])
    func `Identifier converts to and from a string`(string: String, identifier: FluffIdentifier) {
        #expect(FluffIdentifier(string: string) == identifier)
        #expect(identifier.string == string)
    }

    @Test(arguments: ["", "Goblin", "|MM", "Goblin|", "Berserker|Barbarian|XPHB", "Berserker||XPHB|XPHB", "A|B|C|D|E"])
    func `init(string:) returns nil when it isn't valid`(string: String) {
        #expect(FluffIdentifier(string: string) == nil)
    }

    @Test
    func `Identifier from string literal`() {
        #expect("Goblin|MM" as FluffIdentifier == FluffIdentifier("Goblin", source: "MM"))
    }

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
