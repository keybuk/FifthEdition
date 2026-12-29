//
//  SubclassFeature+IdentifierTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct SubclassFeatureIdentifierTests {
    @Test(arguments: [
        (
            "Frenzy|Barbarian|XPHB|Berserker|XPHB|3",
            SubclassFeature.Identifier("Frenzy", subclass: "Berserker|Barbarian|XPHB|XPHB", level: 3, source: "XPHB"),
        ),
        (
            "Frenzy|Barbarian||Berserker||3",
            SubclassFeature.Identifier("Frenzy", subclass: "Berserker|Barbarian", level: 3, source: "PHB"),
        ),
        (
            "Divine Fury|Barbarian||Zealot|XGE|3",
            SubclassFeature.Identifier("Divine Fury", subclass: "Zealot|Barbarian||XGE", level: 3, source: "XGE"),
        ),
        (
            "Blessed Strikes|Cleric||Knowledge||8|TCE",
            SubclassFeature.Identifier("Blessed Strikes", subclass: "Knowledge|Cleric", level: 8, source: "TCE"),
        ),
    ])
    func `Identifier converts to and from a string`(string: String, identifier: SubclassFeature.Identifier) {
        #expect(SubclassFeature.Identifier(string: string) == identifier)
        #expect(identifier.string == string)
    }

    @Test(arguments: [
        ("Frenzy|Barbarian|PHB|Berserker|PHB|3|PHB", "Frenzy|Barbarian||Berserker||3"),
        ("Alchemist|Artificer|EFA|Alchemist|EFA|3|EFA", "Alchemist|Artificer|EFA|Alchemist|EFA|3"),
        ("Frenzy|Barbarian||Berserker||3|", "Frenzy|Barbarian||Berserker||3"),
        ("Frenzy|Barbarian||Berserker||3||Level 3: Frenzy", "Frenzy|Barbarian||Berserker||3"),
    ])
    func `string leaves out default sources`(string: String, expected: String) {
        #expect(SubclassFeature.Identifier(string: string)?.string == expected)
    }

    @Test(arguments: [
        "",
        "Frenzy",
        "Frenzy|Barbarian||Berserker|",
        "|Barbarian||Berserker||3",
        "Frenzy|||Berserker||3",
        "Frenzy|Barbarian||||3",
        "Frenzy|Barbarian||Berserker||three",
        "Frenzy|Barbarian||Berserker||3|PHB|Frenzy|",
    ])
    func `init(string:) returns nil when it isn't valid`(string: String) {
        #expect(SubclassFeature.Identifier(string: string) == nil)
    }

    @Test
    func `uid returns name and source`() {
        let identifier: SubclassFeature.Identifier = "Blessed Strikes|Cleric||Knowledge||8|TCE"
        #expect(identifier.uid == UID("Blessed Strikes", source: "TCE"))
    }

    @Test
    func `Identifier from string literal`() {
        #expect("Frenzy|Barbarian||Berserker||3" as SubclassFeature.Identifier ==
            SubclassFeature.Identifier("Frenzy", subclass: "Berserker|Barbarian", level: 3, source: "PHB"))
    }

    @Test
    func `Case is not significant`() {
        let identifiers: Set<SubclassFeature.Identifier> = [
            "Frenzy|Barbarian||Berserker||3",
            "frenzy|barbarian|phb|berserker|phb|3|phb",
        ]
        #expect(identifiers.count == 1)
    }

    @Test
    func `Features that share a name have identifiers of their own`() {
        let knowledge = SubclassFeature(
            name: "Blessed Strikes",
            source: "TCE",
            subclass: "Knowledge|Cleric",
            level: 8,
        )
        var life = knowledge
        life.subclass = "Life|Cleric"
        #expect(knowledge.uid == life.uid)
        #expect(knowledge.identifier != life.identifier)
    }
}
