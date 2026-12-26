//
//  SkillsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Testing
@testable import FifthEdition

struct SkillsCodableTests {
    @Test
    func `Skills with rules`() throws {
        try testCodable(
            json: """
            {
                "skill": [
                    {
                        "name": "Acrobatics",
                        "source": "PHB",
                        "page": 176,
                        "entries": [
                            "Your Dexterity (Acrobatics) check covers staying on your feet."
                        ]
                    }
                ]
            }
            """,
            value: Skills(
                [
                    Skill.Rules(
                        name: "Acrobatics",
                        source: "PHB",
                        page: 176,
                        entries: ["Your Dexterity (Acrobatics) check covers staying on your feet."],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Skills with meta block`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "dependencies": {
                        "skill": [
                            "PHB"
                        ]
                    }
                },
                "skill": [
                    {
                        "name": "Acrobatics",
                        "source": "PHB",
                        "entries": [
                            "Your Dexterity (Acrobatics) check covers staying on your feet."
                        ]
                    }
                ]
            }
            """,
            value: Skills(
                [
                    Skill.Rules(
                        name: "Acrobatics",
                        source: "PHB",
                        entries: ["Your Dexterity (Acrobatics) check covers staying on your feet."],
                    ),
                ],
                meta: Meta(
                    dependencies: [.skill: ["PHB"]],
                ),
            ),
        )
    }

    @Test
    func `Skills from array literal`() {
        let rules = Skill.Rules(
            name: "Acrobatics",
            source: "PHB",
            entries: ["Your Dexterity (Acrobatics) check covers staying on your feet."],
        )
        let skills: Skills = [rules]
        #expect(skills.skills == [rules])
        #expect(skills.meta == nil)
    }
}
