//
//  Creature+ShortNameTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/25.
//

import Testing
@testable import FifthEdition

struct CreatureShortNameCodableTests {
    @Test
    func `Short name encoded as true when full name`() throws {
        try testCodable(
            json: """
            true
            """,
            value: Creature.ShortName.name,
        )
    }

    @Test
    func `Short name encoded as given short name`() throws {
        try testCodable(
            json: """
            "name"
            """,
            value: Creature.ShortName.custom("name"),
        )
    }
}

struct CreatureShortNameTests {
    @Test
    func `shortName returns creature name lowercased with definite article`() {
        let creature = Creature(name: "Blink Dog",
                                source: "XMM",
                                size: [.medium],
                                type: [.fey])
        #expect(creature.shortName == "the blink dog")
    }

    @Test
    func `shortName removes name suffix after comma`() {
        let creature = Creature(name: "Rakdos Performer, Fire Eater",
                                source: "GGR",
                                size: [.medium],
                                type: [.humanoid])
        #expect(creature.shortName == "the rakdos performer")
    }

    @Test
    func `shortName returns named creature's capitalized first name`() {
        let creature = Creature(name: "Strahd von Zarovich",
                                isNamedCreature: true,
                                source: "CoS",
                                size: [.medium],
                                type: [.undead])
        #expect(creature.shortName == "Strahd")
    }

    @Test
    func `shortName removes dragon age and color`() {
        let creature = Creature(name: "Adult Red Dragon",
                                source: "XMM",
                                size: [.large],
                                type: [.dragon])
        #expect(creature.shortName == "the dragon")
    }

    @Test
    func `shortName removes dracolich age and color`() {
        let creature = Creature(name: "Adult Red Dracolich",
                                source: "XMM",
                                size: [.large],
                                type: [.undead])
        #expect(creature.shortName == "the dracolich")
    }

    @Test
    func `shortName doesn't remove unknown dragon age`() {
        let creature = Creature(name: "Geriatric Red Dragon",
                                source: "XMM",
                                size: [.large],
                                type: [.dragon])
        #expect(creature.shortName == "the geriatric red dragon")
    }

    @Test
    func `shortName returns capitalized full name of named creature`() {
        let creature = Creature(name: "Big Momma",
                                shortNameForm: .name,
                                isNamedCreature: true,
                                source: "LoX",
                                size: [.medium],
                                type: [.humanoid])
        #expect(creature.shortName == "Big Momma")
    }

    @Test
    func `shortName returns lowercased full name with definite article for unnamed creature`() {
        let creature = Creature(name: "Great Worm, Destroyer of Worlds",
                                shortNameForm: .name,
                                source: "Dune",
                                size: [.gargantuan],
                                type: [.monstrosity])
        #expect(creature.shortName == "the great worm, destroyer of worlds")
    }

    @Test
    func `shortName returns lowercased custom name with definite article for unnamed creature`() {
        let creature = Creature(name: "Sand Eater, Purple Worm",
                                shortNameForm: .custom("Worm"),
                                source: "AWM",
                                size: [.gargantuan],
                                type: [.monstrosity])
        #expect(creature.shortName == "the worm")
    }

    @Test
    func `shortName returns capitalized custom name for named creature`() {
        let creature = Creature(name: "Great Kroom, Purple Worm",
                                shortNameForm: .custom("Great Kroom"),
                                isNamedCreature: true,
                                source: "AWM",
                                size: [.gargantuan],
                                type: [.monstrosity])
        #expect(creature.shortName == "Great Kroom")
    }

    @Test(arguments: ["", " ", ","])
    func `shortName returns name without words unchanged`(name: String) {
        let creature = Creature(name: name,
                                isNamedCreature: true,
                                source: "XMM",
                                size: [.medium],
                                type: [.humanoid])
        #expect(creature.shortName == name)
    }
}
