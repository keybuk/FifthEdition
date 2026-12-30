//
//  Proficiencies+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ProficienciesCodableTests {
    @Test
    func `Skills`() throws {
        try testCodable(
            json: """
            {
                "stealth": true,
                "sleight of hand": true
            }
            """,
            value: Proficiencies<Skill>([.stealth, .sleightOfHand]),
        )
    }

    @Test
    func `Any skill`() throws {
        try testCodable(
            json: """
            {
                "any": 2
            }
            """,
            value: Proficiencies<Skill>(choices: [.init(from: [.group(.any)], count: 2)]),
        )
    }

    @Test
    func `Choice of skills`() throws {
        try testCodable(
            json: """
            {
                "athletics": true,
                "choose": {
                    "from": [
                        "arcana",
                        "history"
                    ]
                }
            }
            """,
            value: Proficiencies<Skill>(
                [.athletics],
                choices: [.init(from: [.value(.arcana), .value(.history)])],
            ),
        )
    }

    @Test
    func `Tools`() throws {
        try testCodable(
            json: """
            {
                "herbalism kit": true,
                "anyArtisansTool": 1
            }
            """,
            value: Proficiencies<Tool>(
                [.herbalismKit],
                choices: [.init(from: [.group(.artisansTools)])],
            ),
        )
    }

    @Test
    func `Choice of tools and groups of tools`() throws {
        try testCodable(
            json: """
            {
                "choose": {
                    "from": [
                        "thieves' tools",
                        "anyMusicalInstrument"
                    ],
                    "count": 2
                }
            }
            """,
            value: Proficiencies<Tool>(
                choices: [.init(from: [.value(.thievesTools), .group(.musicalInstrument)], count: 2)],
            ),
        )
    }

    @Test
    func `Languages`() throws {
        try testCodable(
            json: """
            {
                "common": true,
                "anyStandard": 2
            }
            """,
            value: Proficiencies<Language>([.common], choices: [.init(from: [.group(.standard)], count: 2)]),
        )
    }

    @Test
    func `Armor`() throws {
        try testCodable(
            json: """
            {
                "light": true,
                "shield": true,
                "Spiked Armor|SCAG": true
            }
            """,
            value: Proficiencies<ArmorProficiency>([
                .category(.light),
                .category(.shield),
                .armor("Spiked Armor|SCAG"),
            ]),
        )
    }

    @Test
    func `Saving throws`() throws {
        try testCodable(
            json: """
            {
                "choose": {
                    "from": [
                        "int",
                        "wis"
                    ]
                }
            }
            """,
            value: Proficiencies<Ability>(choices: [.init(from: [.value(.intelligence), .value(.wisdom)])]),
        )
    }

    @Test
    func `Expertise`() throws {
        try testCodable(
            json: """
            {
                "anyProficientSkill": 1,
                "thieves' tools": true
            }
            """,
            value: Proficiencies<SkillToolOrLanguage>(
                [.tool(.thievesTools)],
                choices: [.init(from: [.group(.proficientSkill)])],
            ),
        )
    }

    @Test
    func `Choice of skills, tools and languages`() throws {
        try testCodable(
            json: """
            {
                "choose": [
                    {
                        "from": [
                            "anySkill",
                            "anyTool"
                        ],
                        "count": 3
                    }
                ]
            }
            """,
            value: Proficiencies<SkillToolOrLanguage>(
                choices: [.init(from: [.group(.skill), .group(.tool)], count: 3)],
            ),
        )
    }

    @Test
    func `Skill, tool and language`() throws {
        try testCodable(
            json: """
            {
                "perception": true,
                "disguise kit": true,
                "elvish": true
            }
            """,
            value: Proficiencies<SkillToolOrLanguage>([
                .skill(.perception),
                .tool(.disguiseKit),
                .language(.elvish),
            ]),
        )
    }

    @Test
    func `Tool of homebrew among skills, tools and languages`() throws {
        try testCodable(
            json: """
            {
                "engineering kit|MH": true
            }
            """,
            value: Proficiencies<SkillToolOrLanguage>([.tool(Tool(rawValue: "engineering kit|MH"))]),
        )
    }

    @Test
    func `Unknown skill throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Proficiencies<Skill>.self, from: Data(#"{"basketry": true}"#.utf8))
        }
    }

    @Test
    func `Unknown group of tools throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Proficiencies<Tool>.self, from: Data(#"{"anySiegeWeapon": 1}"#.utf8))
        }
    }
}
