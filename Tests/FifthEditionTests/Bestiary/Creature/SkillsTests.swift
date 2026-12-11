//
//  SkillsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

@testable import FifthEdition
import Foundation
import Testing

struct CreatureSkillsCodableTests {
    @Test
    func `Skills encodes as object`() throws {
        try testCodable(
            json: """
            {
                "deception": "+2",
                "performance": "+4"
            }
            """,
            value: Creature.Skills([
                .deception: .modifier(2),
                .performance: .modifier(4),
            ]),
        )
    }

    @Test
    func `Skills encodes choice in object`() throws {
        try testCodable(
            json: """
            {
                "deception": "+5",
                "perception": "+4",
                "other": [
                    {
                        "oneOf": {
                            "arcana": "+7",
                            "history": "+7",
                            "nature": "+7",
                            "religion": "+7"
                        }
                    },
                    {
                        "oneOf": {
                            "intimidation": "+5",
                            "performance": "+5"
                        }
                    },
                ]
            }
            """,
            value: Creature.Skills(
                [
                    .deception: AbilityModifier.modifier(5),
                    .perception: AbilityModifier.modifier(4),
                ],
                other: [
                    .arcana: AbilityModifier.modifier(7),
                    .history: AbilityModifier.modifier(7),
                    .nature: AbilityModifier.modifier(7),
                    .religion: AbilityModifier.modifier(7),
                ],
                [
                    .intimidation: AbilityModifier.modifier(5),
                    .performance: AbilityModifier.modifier(5),
                ],
            ),
        )
    }

    @Test
    func `Skills encodes special`() throws {
        try testCodable(
            json: """
            {
                "deception": "+2",
                "performance": "+4",
                "special": "alchemist's tools +4"
            }
            """,
            value: Creature.Skills([
                .deception: .modifier(2),
                .performance: .modifier(4),
            ],
            special: "alchemist's tools +4"),
        )
    }
}

struct CreatureSkillsCollectionTests {
    @Test
    func `subscript(_:)`() {
        let skills: Creature.Skills = [
            .deception: .modifier(2),
            .performance: .modifier(4),
        ]
        #expect(skills[.deception] == .modifier(2))
        #expect(skills[.performance] == .modifier(4))
        #expect(skills[.intimidation] == nil)
    }

    @Test
    func `isEmpty returns true for empty skills`() {
        let skills = Creature.Skills([:])
        #expect(skills.isEmpty == true)
    }

    @Test
    func `isEmpty returns false if skills`() {
        let skills = Creature.Skills([
            .deception: .modifier(2),
            .performance: .modifier(4),
        ])
        #expect(skills.isEmpty == false)
    }

    @Test
    func `isEmpty returns false if other skills`() {
        let skills = Creature.Skills([:],
                                     other: [
                                         .intimidation: AbilityModifier.modifier(3),
                                         .persuasion: AbilityModifier.modifier(1),
                                     ])
        #expect(skills.isEmpty == false)
    }

    @Test
    func `isEmpty returns false if special`() {
        let skills = Creature.Skills([:],
                                     special: "advantage against humanoids")
        #expect(skills.isEmpty == false)
    }
}

struct CreatureSkillsInitTests {
    @Test
    func `init(_:) sets skills`() {
        let skills = Creature.Skills([
            .deception: .modifier(2),
            .performance: .modifier(4),
        ])
        #expect(skills.skills == [
            .deception: .modifier(2),
            .performance: .modifier(4),
        ])
    }

    @Test
    func `init(_:...) sets skills and other skills`() {
        let skills = Creature.Skills(
            [
                .deception: .modifier(2),
                .performance: .modifier(4),
            ],
            other: [
                .intimidation: AbilityModifier.modifier(3),
                .persuasion: AbilityModifier.modifier(1),
            ],
        )
        #expect(skills.skills == [
            .deception: .modifier(2),
            .performance: .modifier(4),
        ])
        #expect(skills.other == [
            [
                .intimidation: AbilityModifier.modifier(3),
                .persuasion: AbilityModifier.modifier(1),
            ],
        ])
    }

    @Test
    func `init(_:special:) sets skills and special`() {
        let skills = Creature.Skills([.deception: .modifier(2)],
                                     special: "advantage against humanoids")
        #expect(skills.skills == [.deception: .modifier(2)])
        #expect(skills.special == "advantage against humanoids")
    }

    @Test
    func `init(dictionaryLiteral:) sets skills`() {
        let skills: Creature.Skills = [
            .deception: .modifier(2),
            .performance: .modifier(4),
        ]
        #expect(skills.skills == [
            .deception: .modifier(2),
            .performance: .modifier(4),
        ])
    }
}
