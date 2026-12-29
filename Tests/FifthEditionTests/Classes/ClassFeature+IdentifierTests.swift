//
//  ClassFeature+IdentifierTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct ClassFeatureIdentifierTests {
    @Test(arguments: [
        (
            "Rage|Barbarian|XPHB|1",
            ClassFeature.Identifier("Rage", characterClass: "Barbarian|XPHB", level: 1, source: "XPHB"),
        ),
        (
            "Arcane Recovery|Wizard||1",
            ClassFeature.Identifier("Arcane Recovery", characterClass: "Wizard|PHB", level: 1, source: "PHB"),
        ),
        (
            "Primal Knowledge|Barbarian||3|TCE",
            ClassFeature.Identifier("Primal Knowledge", characterClass: "Barbarian|PHB", level: 3, source: "TCE"),
        ),
        (
            "Totems|Barbarian|XPHB|3|WoW",
            ClassFeature.Identifier("Totems", characterClass: "Barbarian|XPHB", level: 3, source: "WoW"),
        ),
    ])
    func `Identifier converts to and from a string`(string: String, identifier: ClassFeature.Identifier) {
        #expect(ClassFeature.Identifier(string: string) == identifier)
        #expect(identifier.string == string)
    }

    @Test(arguments: [
        ("Rage|Barbarian|PHB|1|PHB", "Rage|Barbarian||1"),
        ("Spellcasting|Artificer|EFA|1|EFA", "Spellcasting|Artificer|EFA|1"),
        ("Rage|Barbarian||1|", "Rage|Barbarian||1"),
        ("Rage|Barbarian||1||Level 1: Rage", "Rage|Barbarian||1"),
    ])
    func `string leaves out default sources`(string: String, expected: String) {
        #expect(ClassFeature.Identifier(string: string)?.string == expected)
    }

    @Test(arguments: [
        "",
        "Rage",
        "Rage|Barbarian|PHB",
        "|Barbarian||1",
        "Rage|||1",
        "Rage|Barbarian||one",
        "Rage|Barbarian||1|PHB|Rage|",
    ])
    func `init(string:) returns nil when it isn't valid`(string: String) {
        #expect(ClassFeature.Identifier(string: string) == nil)
    }

    @Test
    func `uid returns name and source`() {
        let identifier: ClassFeature.Identifier = "Primal Knowledge|Barbarian||3|TCE"
        #expect(identifier.uid == UID("Primal Knowledge", source: "TCE"))
    }

    @Test
    func `Identifier from string literal`() {
        #expect("Rage|Barbarian||1" as ClassFeature.Identifier ==
            ClassFeature.Identifier("Rage", characterClass: "Barbarian|PHB", level: 1, source: "PHB"))
    }

    @Test
    func `Case is not significant`() {
        let identifiers: Set<ClassFeature.Identifier> = ["Rage|Barbarian||1", "rage|barbarian|phb|1|phb"]
        #expect(identifiers.count == 1)
    }

    @Test
    func `Features that share a name have identifiers of their own`() {
        let fourth = ClassFeature(
            name: "Ability Score Improvement",
            source: "XPHB",
            characterClass: "Barbarian|XPHB",
            level: 4,
        )
        var eighth = fourth
        eighth.level = 8
        #expect(fourth.uid == eighth.uid)
        #expect(fourth.identifier != eighth.identifier)
    }
}
