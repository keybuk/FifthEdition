//
//  SubclassFeature+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SubclassFeatureCodableTests {
    @Test
    func `Subclass feature with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Frenzy",
                "source": "XPHB",
                "className": "Barbarian",
                "classSource": "XPHB",
                "subclassShortName": "Berserker",
                "subclassSource": "XPHB",
                "level": 3,
                "entries": [
                    "You deal extra damage while your Rage is active."
                ]
            }
            """,
            value: SubclassFeature(
                name: "Frenzy",
                source: "XPHB",
                subclass: "Berserker|Barbarian|XPHB|XPHB",
                level: 3,
                entries: ["You deal extra damage while your Rage is active."],
            ),
        )
    }

    @Test
    func `Subclass feature with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Blessed Strikes",
                "source": "TCE",
                "className": "Cleric",
                "classSource": "PHB",
                "subclassShortName": "Knowledge",
                "subclassSource": "PHB",
                "level": 8,
                "header": 2,
                "page": 31,
                "type": "inset",
                "entries": [
                    "You are blessed with divine might in battle."
                ],
                "isClassFeatureVariant": true,
                "isGainAtNextFeatureLevel": true,
                "otherSources": [
                    {
                        "source": "PHB",
                        "page": 59
                    }
                ],
                "referenceSources": [
                    "DMG"
                ],
                "consumes": {
                    "name": "Channel Divinity"
                },
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true,
                "reprintedAs": [
                    "Blessed Strikes|XPHB"
                ]
            }
            """,
            value: SubclassFeature(
                name: "Blessed Strikes",
                source: "TCE",
                page: 31,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                otherSources: [Citation("PHB", page: 59)],
                referenceSources: ["DMG"],
                reprintedAs: ["Blessed Strikes|XPHB"],
                subclass: "Knowledge|Cleric",
                level: 8,
                cost: ResourceCost("Channel Divinity"),
                isClassFeatureVariant: true,
                isGainedAtNextFeatureLevel: true,
                entries: ["You are blessed with divine might in battle."],
                form: .inset,
                headingDepth: 2,
            ),
        )
    }

    @Test
    func `Subclass feature with proficiencies, defenses and resources`() throws {
        try testCodable(
            json: """
            {
                "name": "Forged in Fire",
                "source": "HB",
                "className": "Artificer",
                "classSource": "TCE",
                "subclassShortName": "Armorer",
                "subclassSource": "HB",
                "level": 3,
                "entries": [],
                "languageProficiencies": [{"any": 1}],
                "skillProficiencies": [{"deception": true}],
                "weaponProficiencies": [{"firearms": true}],
                "itemMasteries": true,
                "itemMasteriesProgression": {"1": 2},
                "armorProficiencies": [{"heavy": true}],
                "toolProficiencies": [{"anyArtisansTool": 1}],
                "savingThrowProficiencies": [{"dex": true}],
                "expertise": [{"anyProficientSkill": 1}],
                "resist": ["cold"],
                "immune": ["fire"],
                "vulnerable": ["thunder"],
                "conditionImmune": ["poisoned"],
                "resources": [{"name": "Embers", "type": "pointPool", "count": 3}]
            }
            """,
            value: SubclassFeature(
                name: "Forged in Fire",
                source: "HB",
                subclass: "Armorer|Artificer|TCE|HB",
                level: 3,
                armorProficiencies: [Proficiencies([.category(.heavy)])],
                conditionImmunities: [.condition(.poisoned)],
                damageImmunities: [.damage(.fire)],
                damageResistances: [.damage(.cold)],
                damageVulnerabilities: [.damage(.thunder)],
                expertise: [Proficiencies(choices: [.init(from: [.group(.proficientSkill)])])],
                languageProficiencies: [Proficiencies(choices: [.init(from: [.group(.any)])])],
                resources: [ResourcePool("Embers", type: .points, count: .fixed(3))],
                savingThrowProficiencies: [Proficiencies([.dexterity])],
                skillProficiencies: [Proficiencies([.deception])],
                toolProficiencies: [Proficiencies(choices: [.init(from: [.group(.artisansTools)])])],
                weaponMasteries: .init(progression: [1: 2]),
                weaponProficiencies: [WeaponProficiencies([.firearms])],
            ),
        )
    }

    @Test
    func `Unknown form throws`() {
        let json = """
        {
            "name": "Frenzy",
            "source": "XPHB",
            "className": "Barbarian",
            "classSource": "XPHB",
            "subclassShortName": "Berserker",
            "subclassSource": "XPHB",
            "level": 3,
            "type": "limerick",
            "entries": []
        }
        """
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(SubclassFeature.self, from: Data(json.utf8))
        }
    }
}
