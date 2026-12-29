//
//  Subclass+IdentifierTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct SubclassIdentifierTests {
    @Test(arguments: [
        (
            "Berserker|Barbarian|XPHB|XPHB",
            Subclass.Identifier("Berserker", characterClass: "Barbarian|XPHB", source: "XPHB"),
        ),
        ("Zealot|Barbarian||XGE", Subclass.Identifier("Zealot", characterClass: "Barbarian|PHB", source: "XGE")),
        ("Berserker|Barbarian|XPHB", Subclass.Identifier("Berserker", characterClass: "Barbarian|XPHB", source: "PHB")),
        ("Berserker|Barbarian", Subclass.Identifier("Berserker", characterClass: "Barbarian|PHB", source: "PHB")),
    ])
    func `Identifier converts to and from a string`(string: String, identifier: Subclass.Identifier) {
        #expect(Subclass.Identifier(string: string) == identifier)
        #expect(identifier.string == string)
    }

    @Test(arguments: [
        ("Berserker|Barbarian|PHB|PHB", "Berserker|Barbarian"),
        ("Berserker|Barbarian||", "Berserker|Barbarian"),
        ("Zealot|Barbarian|PHB|XGE", "Zealot|Barbarian||XGE"),
    ])
    func `string leaves out default sources`(string: String, expected: String) {
        #expect(Subclass.Identifier(string: string)?.string == expected)
    }

    @Test(arguments: ["", "Berserker", "|Barbarian", "Berserker|", "Berserker|Barbarian|PHB|PHB|Berserker"])
    func `init(string:) returns nil when it isn't valid`(string: String) {
        #expect(Subclass.Identifier(string: string) == nil)
    }

    @Test
    func `uid returns short name and source`() {
        let identifier: Subclass.Identifier = "Zealot|Barbarian||XGE"
        #expect(identifier.uid == UID("Zealot", source: "XGE"))
    }

    @Test
    func `Identifier from string literal`() {
        #expect("Berserker|Barbarian" as Subclass.Identifier ==
            Subclass.Identifier("Berserker", characterClass: "Barbarian|PHB", source: "PHB"))
    }

    @Test
    func `Case is not significant`() {
        let identifiers: Set<Subclass.Identifier> = ["Berserker|Barbarian", "berserker|barbarian|phb|phb"]
        #expect(identifiers.count == 1)
    }

    @Test
    func `Subclasses that share a name have identifiers of their own`() {
        let legacy = Subclass(
            name: "Path of the Berserker",
            shortName: "Berserker",
            source: "PHB",
            characterClass: "Barbarian|PHB",
        )
        var modern = legacy
        modern.characterClass = "Barbarian|XPHB"
        #expect(legacy.uid == modern.uid)
        #expect(legacy.identifier != modern.identifier)
    }
}
