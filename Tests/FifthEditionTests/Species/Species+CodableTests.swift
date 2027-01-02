//
//  Species+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpeciesCodableTests {
    @Test
    func `Species with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Orc",
                "source": "XPHB",
                "edition": "one",
                "size": [
                    "M"
                ],
                "speed": {
                    "walk": 30
                },
                "entries": [
                    "You are strong."
                ]
            }
            """,
            value: Species(
                name: "Orc",
                source: "XPHB",
                edition: .modern,
                sizes: [.medium],
                speeds: 30,
                entries: ["You are strong."],
            ),
        )
    }

    @Test
    func `Species that is a copy`() throws {
        try testCodable(
            json: """
            {
                "name": "Gremlin",
                "source": "HB",
                "entries": [
                    "You are small."
                ],
                "_copyOf": {
                    "name": "Goblin",
                    "source": "MPMM"
                }
            }
            """,
            value: Species(name: "Gremlin", source: "HB", copyOf: "Goblin|MPMM", entries: ["You are small."]),
        )
    }

    @Test
    func `Species with versions`() throws {
        try testCodable(
            json: """
            {
                "name": "Elf",
                "source": "HB",
                "entries": [
                    "You are graceful."
                ],
                "_versionUIDs": [
                    {
                        "name": "Elf (Drow)",
                        "source": "HB"
                    },
                    {
                        "name": "Elf (Wood Elf)",
                        "source": "HB"
                    }
                ]
            }
            """,
            value: Species(
                name: "Elf",
                source: "HB",
                versions: ["Elf (Drow)|HB", "Elf (Wood Elf)|HB"],
                entries: ["You are graceful."],
            ),
        )
    }

    @Test
    func `Species that is a version`() throws {
        try testCodable(
            json: """
            {
                "name": "Elf (Drow)",
                "source": "HB",
                "entries": [
                    "You are graceful."
                ],
                "_versionOf": {
                    "name": "Elf",
                    "source": "HB"
                }
            }
            """,
            value: Species(
                name: "Elf (Drow)",
                source: "HB",
                versionOf: "Elf|HB",
                entries: ["You are graceful."],
            ),
        )
    }

    @Test
    func `Species with a subspecies`() throws {
        try testCodable(
            json: """
            {
                "name": "Elf (High)",
                "source": "PHB",
                "entries": [
                    "You are graceful."
                ],
                "_subspecies": "High|Elf|PHB|PHB"
            }
            """,
            value: Species(
                name: "Elf (High)",
                source: "PHB",
                subspecies: "High|Elf|PHB|PHB",
                entries: ["You are graceful."],
            ),
        )
    }

    @Test
    func `Legacy species`() throws {
        try testCodable(
            json: """
            {
                "name": "Orc",
                "source": "VGM",
                "entries": [
                    "You are strong."
                ]
            }
            """,
            value: Species(name: "Orc", source: "VGM", entries: ["You are strong."]),
        )
    }

    @Test
    func `Species with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Elf",
                "alias": [
                    "Fey Folk"
                ],
                "source": "HB",
                "page": 23,
                "otherSources": [
                    {
                        "source": "PL"
                    }
                ],
                "referenceSources": [
                    "DMG"
                ],
                "additionalSources": [
                    {
                        "source": "SCAG",
                        "page": 115
                    }
                ],
                "reprintedAs": [
                    "Elf|XPHB"
                ],
                "edition": "one",
                "ability": [
                    {
                        "dex": 2
                    }
                ],
                "size": [
                    "M",
                    "S"
                ],
                "speed": {
                    "walk": 30,
                    "swim": true
                },
                "abilityEntry": {
                    "type": "item",
                    "name": "Ability Scores:",
                    "entries": [
                        "Any one by 2"
                    ]
                },
                "creatureTypesEntry": {
                    "type": "item",
                    "name": "Creature Type:",
                    "entries": [
                        "Fey, or as you choose"
                    ]
                },
                "sizeEntry": {
                    "type": "item",
                    "name": "Size:",
                    "entries": [
                        "Medium or Small"
                    ]
                },
                "speedEntry": {
                    "type": "item",
                    "name": "Speed:",
                    "entries": [
                        "30 feet, or 40 feet at night"
                    ]
                },
                "entries": [
                    "You are an elf."
                ],
                "darkvision": 60,
                "blindsight": 10,
                "feats": [
                    {
                        "any": 1
                    }
                ],
                "traitTags": [
                    "Improved Resting"
                ],
                "soundClip": {
                    "type": "internal",
                    "path": "races/elf.opus"
                },
                "languageProficiencies": [
                    {
                        "common": true
                    }
                ],
                "skillProficiencies": [
                    {
                        "perception": true
                    }
                ],
                "toolProficiencies": [
                    {
                        "anyArtisansTool": 1
                    }
                ],
                "skillToolLanguageProficiencies": [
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
                ],
                "expertise": [
                    {
                        "anyProficientSkill": 1
                    }
                ],
                "weaponProficiencies": [
                    {
                        "firearms": true
                    }
                ],
                "itemMasteries": true,
                "itemMasteriesProgression": {
                    "1": 2
                },
                "armorProficiencies": [
                    {
                        "heavy": true
                    }
                ],
                "legacy": true,
                "lineage": "VRGR",
                "heightAndWeight": {
                    "baseHeight": 54,
                    "heightMod": "2d10",
                    "baseWeight": 90,
                    "weightMod": "1d4"
                },
                "startingEquipment": [
                    {
                        "_": [
                            "backpack|phb"
                        ]
                    }
                ],
                "additionalSpells": [
                    {
                        "known": {
                            "_": [
                                "light|xphb#c"
                            ]
                        }
                    }
                ],
                "resist": [
                    "cold"
                ],
                "immune": [
                    "radiant"
                ],
                "vulnerable": [
                    "thunder"
                ],
                "conditionImmune": [
                    "poisoned"
                ],
                "creatureTypes": [
                    "fey"
                ],
                "creatureTypeTags": [
                    "elf"
                ],
                "age": {
                    "mature": 100,
                    "max": 750
                },
                "hasFluff": true,
                "hasFluffImages": true,
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true
            }
            """,
            value: Species(
                name: "Elf",
                alias: ["Fey Folk"],
                source: "HB",
                page: 23,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                isLegacy: true,
                otherSources: [Citation("PL")],
                additionalSources: [Citation("SCAG", page: 115)],
                referenceSources: ["DMG"],
                reprintedAs: ["Elf|XPHB"],
                edition: .modern,
                types: [.fey],
                typeEntry: "Fey, or as you choose",
                sizes: [.small, .medium],
                sizeEntry: "Medium or Small",
                speeds: [.walk: [30], .swim: [.walkingSpeed]],
                speedEntry: "30 feet, or 40 feet at night",
                abilityScoreIncreases: [AbilityScoreIncrease([.dexterity: 2])],
                abilityScoreIncreaseEntry: "Any one by 2",
                senses: [.darkvision: 60, .blindsight: 10],
                lineage: .ravenloft,
                age: .init(mature: 100, maximum: 750),
                heightAndWeight: .init(
                    baseHeight: 54,
                    heightModifier: 2 * .d10,
                    baseWeight: 90,
                    weightModifier: .dice(.d4),
                ),
                entries: ["You are an elf."],
                additionalSpells: [
                    AdditionalSpells(grants: [.init([.spell("light|xphb", level: 0)], access: .known)]),
                ],
                armorProficiencies: [Proficiencies([.category(.heavy)])],
                conditionImmunities: [.condition(.poisoned)],
                damageImmunities: [.damage(.radiant)],
                damageResistances: [.damage(.cold)],
                damageVulnerabilities: [.damage(.thunder)],
                expertise: [Proficiencies(choices: [.init(from: [.group(.proficientSkill)])])],
                feats: [AdditionalFeats(choices: [.init()])],
                languageProficiencies: [Proficiencies([.common])],
                skillProficiencies: [Proficiencies([.perception])],
                skillToolLanguageProficiencies: [
                    Proficiencies(choices: [.init(from: [.group(.skill), .group(.tool)], count: 3)]),
                ],
                startingEquipment: [.all([.init(.item("backpack|phb"))])],
                toolProficiencies: [Proficiencies(choices: [.init(from: [.group(.artisansTools)])])],
                traits: [.improvedResting],
                typeTags: ["elf"],
                weaponMasteries: .init(progression: [1: 2]),
                weaponProficiencies: [WeaponProficiencies([.firearms])],
                soundClip: .path("races/elf.opus"),
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }

    @Test
    func `Edition is the one that the species states`() {
        let species: any PublishedContent = Species(
            name: "Orc",
            source: "XPHB",
            reprintedAs: ["Orc|HB"],
            edition: .modern,
            entries: [],
        )
        #expect(species.edition == .modern)
    }
}

struct SpeciesHeightAndWeightCodableTests {
    @Test
    func `Height and weight without a weight modifier`() throws {
        try testCodable(
            json: """
            {
                "baseHeight": 35,
                "heightMod": "2d4",
                "baseWeight": 35
            }
            """,
            value: Species.HeightAndWeight(baseHeight: 35, heightModifier: 2 * .d4, baseWeight: 35),
        )
    }
}

struct SpeciesLineageCodableTests {
    @Test(arguments: [
        (Species.Lineage.complete, "true"),
        (Species.Lineage.playtest, #""UA1""#),
        (Species.Lineage.ravenloft, #""VRGR""#),
    ])
    func `Lineage`(lineage: Species.Lineage, json: String) throws {
        try testCodable(json: json, value: lineage)
    }

    @Test
    func `Unknown lineage throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Species.Lineage.self, from: Data(#""UA2""#.utf8))
        }
    }
}
