//
//  Item+Attunement+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ItemAttunementCodableTests {
    @Test
    func `Attunement by anyone`() throws {
        try testCodable(
            json: """
            {
                "reqAttune": true
            }
            """,
            value: Item.Attunement(requirement: .anyone),
        )
    }

    @Test
    func `Optional attunement`() throws {
        try testCodable(
            json: """
            {
                "reqAttune": "optional"
            }
            """,
            value: Item.Attunement(requirement: .optional),
        )
    }

    @Test
    func `Attunement by a class`() throws {
        try testCodable(
            json: """
            {
                "reqAttune": "by a cleric or paladin of good alignment",
                "reqAttuneTags": [
                    {
                        "class": "cleric|phb",
                        "alignment": [
                            "L",
                            "C",
                            "NX",
                            "G"
                        ]
                    },
                    {
                        "class": "paladin|phb",
                        "alignment": [
                            "L",
                            "C",
                            "NX",
                            "G"
                        ]
                    }
                ]
            }
            """,
            value: Item.Attunement(
                requirement: .restricted("by a cleric or paladin of good alignment"),
                attuners: [
                    .init(alignments: [.alignment(.anyGood)], characterClass: "Cleric|PHB"),
                    .init(alignments: [.alignment(.anyGood)], characterClass: "Paladin|PHB"),
                ],
            ),
        )
    }

    @Test
    func `Attunement of a second form`() throws {
        try testCodable(
            json: """
            {
                "reqAttune": "by a spellcaster",
                "reqAttuneTags": [
                    {
                        "spellcasting": true
                    }
                ],
                "reqAttuneAlt": "optional",
                "reqAttuneAltTags": [
                    {
                        "psionics": true
                    }
                ]
            }
            """,
            value: Item.Attunement(
                requirement: .restricted("by a spellcaster"),
                attuners: [.init(isSpellcaster: true)],
                alternative: .optional,
                alternativeAttuners: [.init(isPsionic: true)],
            ),
        )
    }

    @Test
    func `Attunement by other properties`() throws {
        try testCodable(
            json: """
            {
                "reqAttune": "by a specific individual",
                "reqAttuneTags": [
                    {
                        "background": "dimir operative|ggr",
                        "race": "elf|phb",
                        "creatureType": "humanoid",
                        "size": "S",
                        "languageProficiency": "infernal",
                        "skillProficiency": "arcana",
                        "int": 3
                    }
                ]
            }
            """,
            value: Item.Attunement(
                requirement: .restricted("by a specific individual"),
                attuners: [.init(
                    background: "Dimir Operative|GGR",
                    creatureType: .humanoid,
                    language: .infernal,
                    minimumAbilityScores: [.intelligence: 3],
                    size: .small,
                    skill: .arcana,
                    species: "Elf|PHB",
                )],
            ),
        )
    }
}

struct ItemAttunementInItemTests {
    @Test
    func `Item that says it needs no attunement`() throws {
        let json = """
        {
            "name": "Rope",
            "source": "PHB",
            "reqAttune": false
        }
        """

        #expect(try JSONDecoder().decode(Item.self, from: Data(json.utf8)).attunement == nil)
    }
}
