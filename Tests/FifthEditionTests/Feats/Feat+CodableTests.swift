//
//  Feat+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct FeatCodableTests {
    @Test
    func `Feat with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Alert",
                "source": "XPHB",
                "entries": [
                    "You gain the following benefits."
                ]
            }
            """,
            value: Feat(name: "Alert", source: "XPHB", entries: ["You gain the following benefits."]),
        )
    }

    @Test
    func `Feat that is a copy`() throws {
        try testCodable(
            json: """
            {
                "name": "Vigilant",
                "source": "HB",
                "entries": [
                    "You sleep with one eye open."
                ],
                "_copyOf": {
                    "name": "Alert",
                    "source": "XPHB"
                }
            }
            """,
            value: Feat(
                name: "Vigilant",
                source: "HB",
                copyOf: "Alert|XPHB",
                entries: ["You sleep with one eye open."],
            ),
        )
    }

    @Test
    func `Feat with versions`() throws {
        try testCodable(
            json: """
            {
                "name": "Magic Initiate",
                "source": "XPHB",
                "entries": [
                    "You learn cantrips."
                ],
                "_versionUIDs": [
                    {
                        "name": "Magic Initiate (Cleric)",
                        "source": "XPHB"
                    },
                    {
                        "name": "Magic Initiate (Druid)",
                        "source": "XPHB"
                    }
                ]
            }
            """,
            value: Feat(
                name: "Magic Initiate",
                source: "XPHB",
                versions: ["Magic Initiate (Cleric)|XPHB", "Magic Initiate (Druid)|XPHB"],
                entries: ["You learn cantrips."],
            ),
        )
    }

    @Test
    func `Feat that is a version`() throws {
        try testCodable(
            json: """
            {
                "name": "Magic Initiate (Cleric)",
                "source": "XPHB",
                "entries": [
                    "You learn cantrips."
                ],
                "_versionOf": {
                    "name": "Magic Initiate",
                    "source": "XPHB"
                }
            }
            """,
            value: Feat(
                name: "Magic Initiate (Cleric)",
                source: "XPHB",
                versionOf: "Magic Initiate|XPHB",
                entries: ["You learn cantrips."],
            ),
        )
    }

    @Test
    func `Feat with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Alert",
                "alias": ["Wary"],
                "prerequisite": [{"level": 4}],
                "source": "XPHB",
                "additionalSources": [{"source": "SCAG", "page": 115}],
                "page": 200,
                "entries": ["You gain the following benefits."],
                "ability": [{"dex": 1}],
                "otherSources": [{"source": "PL"}],
                "referenceSources": ["DMG"],
                "reprintedAs": ["Alert|HB"],
                "repeatable": true,
                "repeatableNote": "Once for each skill",
                "repeatableHidden": true,
                "category": "G",
                "additionalSpells": [{"known": {"_": ["light|xphb#c"]}}],
                "languageProficiencies": [{"any": 1}],
                "skillProficiencies": [{"perception": true}],
                "weaponProficiencies": [{"firearms": true}],
                "itemMasteries": true,
                "itemMasteriesProgression": {"1": 2},
                "armorProficiencies": [{"heavy": true}],
                "toolProficiencies": [{"anyArtisansTool": 1}],
                "skillToolLanguageProficiencies": [{"choose": [{"from": ["anySkill", "anyTool"], "count": 3}]}],
                "savingThrowProficiencies": [{"dex": true}],
                "optionalfeatureProgression": [{"name": "Maneuvers", "featureType": ["MV:B"], "progression": {"*": 2}}],
                "featProgression": [{"name": "Fighting Style", "category": ["FS"], "progression": {"*": 1}}],
                "expertise": [{"anyProficientSkill": 1}],
                "resist": [{"choose": {"from": ["acid", "cold"]}}],
                "immune": ["radiant"],
                "vulnerable": ["thunder"],
                "conditionImmune": ["poisoned"],
                "senses": [{"blindsight": 10}],
                "bonusSenses": [{"darkvision": 60}],
                "traitTags": ["Speed"],
                "hasFluff": true,
                "hasFluffImages": true,
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true
            }
            """,
            value: Feat(
                name: "Alert",
                alias: ["Wary"],
                source: "XPHB",
                page: 200,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                otherSources: [Citation("PL")],
                additionalSources: [Citation("SCAG", page: 115)],
                referenceSources: ["DMG"],
                reprintedAs: ["Alert|HB"],
                category: .general,
                prerequisites: [Prerequisite(level: 4)],
                repeatable: .init(note: "Once for each skill", isHidden: true),
                abilityScoreIncreases: [AbilityScoreIncrease([.dexterity: 1])],
                entries: ["You gain the following benefits."],
                additionalSpells: [
                    AdditionalSpells(grants: [.init([.spell("light|xphb", level: 0)], access: .known)]),
                ],
                armorProficiencies: [Proficiencies([.category(.heavy)])],
                bonusSenses: [.darkvision: 60],
                conditionImmunities: [.condition(.poisoned)],
                damageImmunities: [.damage(.radiant)],
                damageResistances: [.choice([.damage(.acid), .damage(.cold)])],
                damageVulnerabilities: [.damage(.thunder)],
                expertise: [Proficiencies(choices: [.init(from: [.group(.proficientSkill)])])],
                feats: [FeatureProgression("Fighting Style", types: [.fightingStyle], gains: .immediately(1))],
                languageProficiencies: [Proficiencies(choices: [.init(from: [.group(.any)])])],
                optionalFeatures: [
                    FeatureProgression("Maneuvers", types: [.battleMasterManeuver], gains: .immediately(2)),
                ],
                savingThrowProficiencies: [Proficiencies([.dexterity])],
                senses: [.blindsight: 10],
                skillProficiencies: [Proficiencies([.perception])],
                skillToolLanguageProficiencies: [
                    Proficiencies(choices: [.init(from: [.group(.skill), .group(.tool)], count: 3)]),
                ],
                toolProficiencies: [Proficiencies(choices: [.init(from: [.group(.artisansTools)])])],
                traits: [.speed],
                weaponMasteries: .init(progression: [1: 2]),
                weaponProficiencies: [WeaponProficiencies([.firearms])],
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }
}
