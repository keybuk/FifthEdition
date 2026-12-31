//
//  Species+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpeciesCopyingTests {
    @Test
    func `Copy takes what it leaves out and removes what it says to`() throws {
        let json = #"""
        {
            "race": [
                {
                    "name": "Boggart",
                    "source": "LFL",
                    "lineage": null,
                    "darkvision": 120,
                    "_copy": {
                        "name": "Goblin",
                        "source": "MPMM",
                        "_mod": {
                            "entries": {"mode": "appendArr", "items": "You are a boggart."}
                        }
                    }
                },
                {
                    "name": "Goblin",
                    "source": "MPMM",
                    "page": 19,
                    "size": ["S"],
                    "speed": 30,
                    "darkvision": 60,
                    "blindsight": 10,
                    "lineage": "VRGR",
                    "entries": ["You are small."]
                }
            ]
        }
        """#
        let taxonomy = try JSONDecoder().decode(
            Taxonomy.self,
            from: Data(json.utf8),
            configuration: Taxonomy.emptyConfiguration(editions: [:]),
        )
        #expect(taxonomy.species.first == Species(
            name: "Boggart",
            source: "LFL",
            copyOf: "Goblin|MPMM",
            sizes: [.small],
            speeds: 30,
            senses: [.darkvision: 120, .blindsight: 10],
            entries: ["You are small.", "You are a boggart."],
        ))
    }

    @Test(arguments: [("MM", Edition.legacy), ("XMM", nil)])
    func `Copy takes the edition of a parent from the same source only`(source: String, edition: Edition?) throws {
        let json = #"""
        {
            "race": [
                {"name": "Goblin", "source": "MM", "edition": "classic", "entries": []},
                {"name": "Boggart", "source": "\#(source)", "_copy": {"name": "Goblin", "source": "MM"}}
            ]
        }
        """#
        let taxonomy = try JSONDecoder().decode(
            Taxonomy.self,
            from: Data(json.utf8),
            configuration: Taxonomy.emptyConfiguration(editions: [:]),
        )
        #expect(taxonomy.species.last?._edition == edition)
    }
}

struct SpeciesVersionsTests {
    @Test
    func `Abstract version makes a species for each implementation`() throws {
        let json = #"""
        {
            "race": [{
                "name": "Dragonborn",
                "source": "XPHB",
                "size": ["M"],
                "speed": 30,
                "darkvision": 60,
                "entries": [
                    {"type": "entries", "name": "Draconic Ancestry", "entries": ["Choose a dragon."]},
                    {"type": "entries", "name": "Damage Resistance", "entries": ["You resist its damage."]}
                ],
                "_versions": [{
                    "_abstract": {
                        "name": "Dragonborn ({{color}})",
                        "source": "XPHB",
                        "_mod": {
                            "entries": [
                                {"mode": "removeArr", "names": "Draconic Ancestry"},
                                {
                                    "mode": "replaceArr",
                                    "replace": "Damage Resistance",
                                    "items": {
                                        "type": "entries",
                                        "name": "Damage Resistance",
                                        "entries": ["You resist {{damageType}} damage."]
                                    }
                                }
                            ]
                        }
                    },
                    "_implementations": [
                        {"_variables": {"color": "Black", "damageType": "Acid"}, "resist": ["acid"]},
                        {"_variables": {"color": "Blue", "damageType": "Lightning"}, "resist": ["lightning"]}
                    ]
                }]
            }]
        }
        """#
        let species = try JSONDecoder().decode(
            Taxonomy.self,
            from: Data(json.utf8),
            configuration: Taxonomy.emptyConfiguration(editions: [:]),
        ).species
        #expect(species.map(\.name) == ["Dragonborn", "Dragonborn (Black)", "Dragonborn (Blue)"])
        #expect(species[0].versions == [species[1].uid, species[2].uid])
        #expect(species[1] == Species(
            name: "Dragonborn (Black)",
            source: "XPHB",
            versionOf: species[0].uid,
            sizes: [.medium],
            speeds: 30,
            senses: [.darkvision: 60],
            entries: [.entries(.init(name: "Damage Resistance", entries: ["You resist Acid damage."]))],
            damageResistances: [.damage(.acid)],
        ))
        #expect(species[2].damageResistances == [.damage(.lightning)])
    }

    @Test
    func `Version takes away what it states as null`() throws {
        let json = #"""
        {
            "race": [{
                "name": "Custom Lineage",
                "source": "TCE",
                "darkvision": 60,
                "skillProficiencies": [{"any": 1}],
                "entries": [],
                "_versions": [
                    {"name": "Custom Lineage; Darkvision", "source": "TCE", "skillProficiencies": null},
                    {"name": "Custom Lineage; Skill Proficiency", "source": "TCE", "darkvision": null}
                ]
            }]
        }
        """#
        let species = try JSONDecoder().decode(
            Taxonomy.self,
            from: Data(json.utf8),
            configuration: Taxonomy.emptyConfiguration(editions: [:]),
        ).species
        #expect(species.map(\.senses) == [[.darkvision: 60], [.darkvision: 60], [:]])
        #expect(species.map(\.skillProficiencies.count) == [1, 0, 1])
    }
}
