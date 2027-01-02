//
//  ClassFeature+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ClassFeatureCodableTests {
    @Test
    func `Class feature with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Rage",
                "source": "XPHB",
                "className": "Barbarian",
                "classSource": "XPHB",
                "level": 1,
                "entries": [
                    "You can imbue yourself with a primal power called Rage."
                ]
            }
            """,
            value: ClassFeature(
                name: "Rage",
                source: "XPHB",
                characterClass: "Barbarian|XPHB",
                level: 1,
                entries: ["You can imbue yourself with a primal power called Rage."],
            ),
        )
    }

    @Test
    func `Class feature with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Channel Divinity: Harness Divine Power",
                "source": "TCE",
                "className": "Cleric",
                "classSource": "PHB",
                "level": 2,
                "header": 2,
                "page": 31,
                "type": "inset",
                "entries": [
                    "You can expend a use of your Channel Divinity to fuel your spells."
                ],
                "isClassFeatureVariant": true,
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
                    "Channel Divinity|XPHB"
                ]
            }
            """,
            value: ClassFeature(
                name: "Channel Divinity: Harness Divine Power",
                source: "TCE",
                page: 31,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                otherSources: [Citation("PHB", page: 59)],
                referenceSources: ["DMG"],
                reprintedAs: ["Channel Divinity|XPHB"],
                characterClass: "Cleric|PHB",
                level: 2,
                cost: ResourceCost("Channel Divinity"),
                isClassFeatureVariant: true,
                entries: ["You can expend a use of your Channel Divinity to fuel your spells."],
                form: .inset,
                headingDepth: 2,
            ),
        )
    }

    @Test
    func `Class feature with proficiencies, defenses and resources`() throws {
        try testCodable(
            json: """
            {
                "name": "Forged in Fire",
                "source": "HB",
                "className": "Artificer",
                "classSource": "TCE",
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
            value: ClassFeature(
                name: "Forged in Fire",
                source: "HB",
                characterClass: "Artificer|TCE",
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
            "name": "Rage",
            "source": "XPHB",
            "className": "Barbarian",
            "classSource": "XPHB",
            "level": 1,
            "type": "limerick",
            "entries": []
        }
        """
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ClassFeature.self, from: Data(json.utf8))
        }
    }
}
