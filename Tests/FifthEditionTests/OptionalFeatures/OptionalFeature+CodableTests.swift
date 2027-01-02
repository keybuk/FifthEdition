//
//  OptionalFeature+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct OptionalFeatureCodableTests {
    @Test
    func `Optional feature with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Careful Spell",
                "source": "XPHB",
                "featureType": [
                    "MM"
                ],
                "entries": [
                    "Protect creatures."
                ]
            }
            """,
            value: OptionalFeature(
                name: "Careful Spell",
                source: "XPHB",
                types: [.metamagic],
                entries: ["Protect creatures."],
            ),
        )
    }

    @Test
    func `Optional feature with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Careful Spell",
                "prerequisite": [
                    {
                        "level": 4
                    }
                ],
                "entries": [
                    "Protect creatures."
                ],
                "source": "XPHB",
                "page": 141,
                "featureType": [
                    "MM",
                    "EI"
                ],
                "otherSources": [
                    {
                        "source": "PL"
                    }
                ],
                "referenceSources": [
                    "DMG"
                ],
                "legacy": true,
                "reprintedAs": [
                    "Careful Spell|HB"
                ],
                "isClassFeatureVariant": true,
                "additionalSpells": [
                    {
                        "known": {
                            "_": [
                                "light|xphb#c"
                            ]
                        }
                    }
                ],
                "languageProficiencies": [
                    {
                        "any": 1
                    }
                ],
                "skillProficiencies": [
                    {
                        "deception": true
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
                "consumes": {
                    "name": "Sorcery Point",
                    "amount": 2
                },
                "senses": [
                    {
                        "darkvision": 120
                    }
                ],
                "optionalfeatureProgression": [
                    {
                        "name": "Maneuvers",
                        "featureType": [
                            "MV:B"
                        ],
                        "progression": {
                            "*": 1
                        }
                    }
                ],
                "featProgression": [
                    {
                        "name": "Origin Feat",
                        "category": [
                            "O"
                        ],
                        "progression": {
                            "*": 1
                        }
                    }
                ],
                "expertise": [
                    {
                        "anyProficientSkill": 1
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
                "hasFluff": true,
                "hasFluffImages": true,
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true
            }
            """,
            value: OptionalFeature(
                name: "Careful Spell",
                source: "XPHB",
                page: 141,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                isLegacy: true,
                otherSources: [Citation("PL")],
                referenceSources: ["DMG"],
                reprintedAs: ["Careful Spell|HB"],
                types: [.metamagic, .eldritchInvocation],
                prerequisites: [Prerequisite(level: 4)],
                cost: ResourceCost("Sorcery Point", amount: 2...2),
                isClassFeatureVariant: true,
                entries: ["Protect creatures."],
                additionalSpells: [
                    AdditionalSpells(grants: [.init([.spell("light|xphb", level: 0)], access: .known)]),
                ],
                armorProficiencies: [Proficiencies([.category(.heavy)])],
                conditionImmunities: [.condition(.poisoned)],
                damageImmunities: [.damage(.radiant)],
                damageResistances: [.damage(.cold)],
                damageVulnerabilities: [.damage(.thunder)],
                expertise: [Proficiencies(choices: [.init(from: [.group(.proficientSkill)])])],
                feats: [FeatureProgression("Origin Feat", types: [.origin], gains: .immediately(1))],
                languageProficiencies: [Proficiencies(choices: [.init(from: [.group(.any)])])],
                optionalFeatures: [FeatureProgression(
                    "Maneuvers",
                    types: [.battleMasterManeuver],
                    gains: .immediately(1),
                )],
                senses: [.darkvision: 120],
                skillProficiencies: [Proficiencies([.deception])],
                skillToolLanguageProficiencies: [
                    Proficiencies(choices: [.init(from: [.group(.skill), .group(.tool)], count: 3)]),
                ],
                toolProficiencies: [Proficiencies(choices: [.init(from: [.group(.artisansTools)])])],
                weaponMasteries: .init(progression: [1: 2]),
                weaponProficiencies: [WeaponProficiencies([.firearms])],
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }
}
