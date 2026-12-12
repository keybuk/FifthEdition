//
//  ChallengeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CreatureChallengeCodableTests {
    @Test
    func `Challenge encodes challenge rating as string`() throws {
        try testCodable(
            json: """
            "5"
            """,
            value: Creature.Challenge(.cr(5)),
        )
    }

    @Test
    func `Challenge encodes special challenge rating as string`() throws {
        try testCodable(
            json: """
            "equal to your level"
            """,
            value: Creature.Challenge(.special("equal to your level")),
        )
    }

    @Test
    func `Challenge encodes challenge rating with experience points as object`() throws {
        try testCodable(
            json: """
            {
                "cr": "5",
                "xp": 13500
            }
            """,
            value: Creature.Challenge(.cr(5), experiencePoints: .xp(13500)),
        )
    }

    @Test
    func `Challenge encodes challenge rating with lair xp as object`() throws {
        try testCodable(
            json: """
            {
                "cr": "5",
                "xpLair": 14500
            }
            """,
            value: Creature.Challenge(.cr(5), lair: .xp(14500)),
        )
    }

    @Test
    func `Challenge encodes challenge rating with mythic xp as object`() throws {
        var challenge = Creature.Challenge(.cr(23))
        challenge.mythic = Creature.Challenge.Encounter(experiencePoints: .xp(100_000))
        try testCodable(
            json: """
            {
                "cr": "23",
                "xpMythic": 100000
            }
            """,
            value: challenge,
        )
    }

    @Test
    func `Challenge encodes challenge rating with coven xp as object`() throws {
        try testCodable(
            json: """
            {
                "cr": "5",
                "xpCoven": 13750
            }
            """,
            value: Creature.Challenge(.cr(5), coven: .xp(13750)),
        )
    }

    @Test
    func `Challenge encodes challenge rating with lair cr as object`() throws {
        try testCodable(
            json: """
            {
                "cr": "5",
                "lair": "7"
            }
            """,
            value: Creature.Challenge(.cr(5), lair: .cr(7)),
        )
    }

    @Test
    func `Challenge encodes challenge rating with coven cr as object`() throws {
        try testCodable(
            json: """
            {
                "cr": "5",
                "coven": "6"
            }
            """,
            value: Creature.Challenge(.cr(5), coven: .cr(6)),
        )
    }
}

struct CreatureChallengeInitTests {
    @Test
    func `init(_:) sets encounter challenge rating`() {
        let challenge = Creature.Challenge(.cr(5))
        #expect(challenge.encounter?.challengeRating == .cr(5))
    }

    @Test
    func `init(_:experiencePoints:) sets encounter`() {
        let challenge = Creature.Challenge(.cr(5), experiencePoints: .xp(13500))
        #expect(challenge.encounter?.challengeRating == .cr(5))
        #expect(challenge.encounter?.experiencePoints == .xp(13500))
    }

    @Test
    func `init(_:lair:) sets lair experience points`() {
        let challenge = Creature.Challenge(.cr(5), lair: .xp(14500))
        #expect(challenge.lair?.experiencePoints == .xp(14500))
    }

    @Test
    func `init(_:coven:) sets coven experience points`() {
        let challenge = Creature.Challenge(.cr(5), coven: .xp(13750))
        #expect(challenge.coven?.experiencePoints == .xp(13750))
    }

    @Test
    func `init(_:lair:) sets lair challenge rating`() {
        let challenge = Creature.Challenge(.cr(5), lair: .cr(6))
        #expect(challenge.lair?.challengeRating == .cr(6))
    }

    @Test
    func `init(_:coven:) sets coven challenge rating`() {
        let challenge = Creature.Challenge(.cr(5), coven: .cr(6))
        #expect(challenge.coven?.challengeRating == .cr(6))
    }

    @Test
    func `init(_:proficiencyBonus) sets proficiency bonus`() {
        let challenge = Creature.Challenge(.cr(5), proficiencyBonus: .bonus(5))
        #expect(challenge.proficiencyBonus == .bonus(5))
    }

    @Test
    func `init(integerLiteral:) sets encounter`() {
        let challenge: Creature.Challenge = 5
        #expect(challenge.encounter?.challengeRating == .cr(5))
    }

    @Test
    func `init(stringLiteral:) sets encounter special`() {
        let challenge: Creature.Challenge = "equal to your level"
        #expect(challenge.encounter?.challengeRating == .special("equal to your level"))
    }
}

struct CreatureChallengeEncounterInitTests {
    @Test
    func `init(challengeRating:) sets challenge rating`() {
        let encounter = Creature.Challenge.Encounter(challengeRating: .cr(15))
        #expect(encounter.challengeRating == .cr(15))
    }

    @Test
    func `init(challengeRating:experiencePoints:) sets challenge rating and experience points`() {
        let encounter = Creature.Challenge.Encounter(challengeRating: .cr(15),
                                                     experiencePoints: .xp(13500))
        #expect(encounter.challengeRating == .cr(15))
        #expect(encounter.experiencePoints == .xp(13500))
    }

    @Test
    func `init(experiencePoints:) sets experience points`() {
        let encounter = Creature.Challenge.Encounter(experiencePoints: .xp(13000))
        #expect(encounter.experiencePoints == .xp(13000))
    }

    @Test
    func `init(integerLiteral:) sets challenge rating`() {
        let encounter: Creature.Challenge.Encounter = 15
        #expect(encounter.challengeRating == .cr(15))
    }

    @Test
    func `init(integerLiteral:) sets experience points`() {
        let encounter: Creature.Challenge.Encounter = 150
        #expect(encounter.experiencePoints == .xp(150))
    }

    @Test
    func `init(stringLiteral:) sets challenge rating special`() {
        let encounter: Creature.Challenge.Encounter = "equal to your pb"
        #expect(encounter.challengeRating == .special("equal to your pb"))
    }
}
