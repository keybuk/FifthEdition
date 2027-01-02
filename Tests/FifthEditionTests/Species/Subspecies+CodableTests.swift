//
//  Subspecies+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SubspeciesCodableTests {
    @Test
    func `Subspecies with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Hill",
                "source": "PHB",
                "raceName": "Dwarf",
                "raceSource": "PHB",
                "entries": [
                    "You are wise."
                ]
            }
            """,
            value: Subspecies(name: "Hill", species: "Dwarf|PHB", source: "PHB", entries: ["You are wise."]),
        )
    }

    @Test
    func `Subspecies that is a copy`() throws {
        try testCodable(
            json: """
            {
                "name": "Dale",
                "source": "HB",
                "raceName": "Dwarf",
                "raceSource": "PHB",
                "entries": [
                    "You are wise."
                ],
                "_copyOf": "Hill|Dwarf|PHB|PHB"
            }
            """,
            value: Subspecies(
                name: "Dale",
                species: "Dwarf|PHB",
                source: "HB",
                copyOf: "Hill|Dwarf|PHB|PHB",
                entries: ["You are wise."],
            ),
        )
    }

    @Test
    func `Subspecies with versions`() throws {
        try testCodable(
            json: """
            {
                "name": "Ravenite",
                "source": "EGW",
                "raceName": "Dragonborn",
                "raceSource": "PHB",
                "entries": [
                    "You strike back."
                ],
                "_versionUIDs": [
                    {
                        "name": "Dragonborn (Ravenite; Black)",
                        "source": "EGW"
                    },
                    {
                        "name": "Dragonborn (Ravenite; Red)",
                        "source": "EGW"
                    }
                ]
            }
            """,
            value: Subspecies(
                name: "Ravenite",
                species: "Dragonborn|PHB",
                source: "EGW",
                versions: ["Dragonborn (Ravenite; Black)|EGW", "Dragonborn (Ravenite; Red)|EGW"],
                entries: ["You strike back."],
            ),
        )
    }

    @Test
    func `Subspecies without a name of its own`() throws {
        try testCodable(
            json: """
            {
                "source": "PHB",
                "raceName": "Human",
                "raceSource": "PHB",
                "ability": [
                    {
                        "str": 1
                    }
                ]
            }
            """,
            value: Subspecies(
                name: "Human",
                species: "Human|PHB",
                source: "PHB",
                abilityScoreIncreases: [AbilityScoreIncrease([.strength: 1])],
                entries: [],
            ),
        )
    }

    @Test
    func `Subspecies that takes away what its species gives`() throws {
        try testCodable(
            json: """
            {
                "name": "Ravenite",
                "source": "EGW",
                "raceName": "Dragonborn",
                "raceSource": "PHB",
                "resist": null
            }
            """,
            value: Subspecies(
                name: "Ravenite",
                species: "Dragonborn|PHB",
                source: "EGW",
                entries: [],
                replacedProperties: [.damageResistances],
            ),
        )
    }

    @Test
    func `Subspecies with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "High",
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
                    "You are an elf.",
                    {
                        "type": "entries",
                        "name": "Cantrip",
                        "entries": [
                            "You know a cantrip."
                        ],
                        "data": {
                            "overwrite": "Elf Culture"
                        }
                    }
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
                "basicRules2024": true,
                "raceName": "Elf",
                "raceSource": "PHB",
                "overwrite": {
                    "ability": true
                }
            }
            """,
            value: Subspecies(
                name: "High",
                alias: ["Fey Folk"],
                species: "Elf|PHB",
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
                entries: [
                    "You are an elf.",
                    .entries(.init(name: "Cantrip", entries: ["You know a cantrip."])),
                ],
                replacedTraits: ["Cantrip": "Elf Culture"],
                replacedProperties: [.abilityScoreIncreases],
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
    func `Unknown replaced property throws`() {
        let json = #"""
        {"name": "Hill", "source": "PHB", "raceName": "Dwarf", "raceSource": "PHB", "overwrite": {"age": true}}
        """#
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Subspecies.self, from: Data(json.utf8))
        }
    }

    @Test
    func `Subspecies without a species throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Subspecies.self, from: Data(#"{"name": "Hill", "source": "PHB"}"#.utf8))
        }
    }
}
