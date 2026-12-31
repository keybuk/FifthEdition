//
//  Subspecies+IdentifierTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import Testing
@testable import FifthEdition

struct SubspeciesIdentifierTests {
    @Test(arguments: [
        ("Hill|Dwarf|PHB|PHB", Subspecies.Identifier("Hill", species: "Dwarf|PHB", source: "PHB")),
        (
            "Mark of Warding|Dwarf|PHB|ERLW",
            Subspecies.Identifier("Mark of Warding", species: "Dwarf|PHB", source: "ERLW"),
        ),
    ])
    func `Identifier converts to and from a string`(string: String, identifier: Subspecies.Identifier) {
        #expect(Subspecies.Identifier(string: string) == identifier)
        #expect(identifier.string == string)
    }

    @Test(arguments: [
        "",
        "Hill",
        "Hill|PHB",
        "Hill|Dwarf|PHB",
        "|Dwarf|PHB|PHB",
        "Hill|Dwarf||PHB",
        "Hill|Dwarf|PHB|PHB|Hill"
    ])
    func `init(string:) returns nil when it isn't valid`(string: String) {
        #expect(Subspecies.Identifier(string: string) == nil)
    }

    @Test
    func `uid returns name and source`() {
        let identifier: Subspecies.Identifier = "Mark of Warding|Dwarf|PHB|ERLW"
        #expect(identifier.uid == UID("Mark of Warding", source: "ERLW"))
    }

    @Test(arguments: [
        ("High|Elf|PHB|PHB", "Elf (High)"),
        ("Joraga Nation|Elf (Zendikar)|PSZ|PSZ", "Elf (Zendikar; Joraga Nation)"),
        ("Dragonborn|Dragonborn|PHB|PHB", "Dragonborn"),
    ] as [(Subspecies.Identifier, String)])
    func `mergedName has the name of the species`(identifier: Subspecies.Identifier, expected: String) {
        #expect(identifier.mergedName == expected)
    }

    @Test
    func `Identifier from string literal`() {
        #expect("Hill|Dwarf|PHB|PHB" as Subspecies.Identifier ==
            Subspecies.Identifier("Hill", species: "Dwarf|PHB", source: "PHB"))
    }

    @Test
    func `Case is not significant`() {
        let identifiers: Set<Subspecies.Identifier> = ["Hill|Dwarf|PHB|PHB", "hill|dwarf|phb|phb"]
        #expect(identifiers.count == 1)
    }

    @Test
    func `Subspecies that share a name have identifiers of their own`() {
        let human = Subspecies(name: "Mark of Finding", species: "Human|PHB", source: "ERLW", entries: [])
        var halfOrc = human
        halfOrc.species = "Half-Orc|PHB"
        #expect(human.uid == halfOrc.uid)
        #expect(human.identifier != halfOrc.identifier)
    }
}
