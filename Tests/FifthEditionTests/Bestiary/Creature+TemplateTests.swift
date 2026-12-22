//
//  Creature+TemplateTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Testing
@testable import FifthEdition

struct CreatureTemplateMeetsTests {
    static let bear = Creature(name: "Brown Bear",
                               source: "MM",
                               size: [.large],
                               type: [.beast],
                               abilities: [.intelligence: 2],
                               challenge: Creature.Challenge(.cr(1)))

    @Test
    func `Creature meets an empty prerequisite`() {
        #expect(Self.bear.meets(CreatureTemplate.Prerequisite()))
    }

    @Test
    func `Creature meets a prerequisite of every part`() {
        #expect(Self.bear.meets(CreatureTemplate.Prerequisite(
            size: .tiny ... .huge,
            types: [.beast, .plant],
            abilities: [.intelligence: 1...3],
            challengeRating: 0...2,
        )))
    }

    @Test
    func `Creature of another size doesn't meet the prerequisite`() {
        #expect(!Self.bear.meets(CreatureTemplate.Prerequisite(size: .tiny ... .medium)))
    }

    @Test
    func `Creature of another type doesn't meet the prerequisite`() {
        #expect(!Self.bear.meets(CreatureTemplate.Prerequisite(types: [.plant])))
    }

    @Test
    func `Creature with an ability out of range doesn't meet the prerequisite`() {
        #expect(!Self.bear.meets(CreatureTemplate.Prerequisite(abilities: [.intelligence: 3...30])))
    }

    @Test
    func `Creature without an ability score doesn't meet a prerequisite for it`() {
        #expect(!Self.bear.meets(CreatureTemplate.Prerequisite(abilities: [.wisdom: 1...30])))
    }

    @Test
    func `Creature with a challenge rating out of range doesn't meet the prerequisite`() {
        #expect(!Self.bear.meets(CreatureTemplate.Prerequisite(challengeRating: 7...30)))
    }

    @Test
    func `Creature without a challenge rating doesn't meet a prerequisite for it`() {
        var creature = Self.bear
        creature.challenge = nil
        #expect(!creature.meets(CreatureTemplate.Prerequisite(challengeRating: 0...30)))
    }
}
