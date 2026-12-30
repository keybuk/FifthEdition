//
//  Subclass+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct SubclassCodableTests {
    @Test
    func `Subclass with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Path of the Berserker",
                "shortName": "Berserker",
                "source": "XPHB",
                "className": "Barbarian",
                "classSource": "XPHB"
            }
            """,
            value: Subclass(
                name: "Path of the Berserker",
                shortName: "Berserker",
                source: "XPHB",
                characterClass: "Barbarian|XPHB",
            ),
        )
    }

    @Test
    func `Subclass with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Path of the Berserker",
                "shortName": "Berserker",
                "alias": [
                    "Berserker"
                ],
                "source": "PHB",
                "className": "Barbarian",
                "classSource": "PHB",
                "edition": "classic",
                "isReprinted": true,
                "reprintedAs": [
                    "Berserker|Barbarian|XPHB|XPHB"
                ],
                "page": 49,
                "optionalfeatureProgression": [
                    {
                        "name": "Fighting Style",
                        "featureType": [
                            "FS:F"
                        ],
                        "progression": {
                            "1": 1
                        }
                    }
                ],
                "featProgression": [
                    {
                        "name": "Epic Boon",
                        "category": [
                            "EB"
                        ],
                        "progression": {
                            "19": 1
                        }
                    }
                ],
                "subclassFeatures": [
                    "Path of the Berserker|Barbarian||Berserker||3",
                    "Mindless Rage|Barbarian||Berserker||6"
                ],
                "subclassTableGroups": [
                    {
                        "colLabels": [
                            "Fury"
                        ],
                        "rows": [
                            [
                                1
                            ]
                        ]
                    }
                ],
                "otherSources": [
                    {
                        "source": "TCE",
                        "page": 24
                    }
                ],
                "referenceSources": [
                    "DMG"
                ],
                "additionalSpells": [
                    {
                        "prepared": {
                            "3": [
                                "Bless|PHB"
                            ]
                        }
                    }
                ],
                "hasFluff": true,
                "hasFluffImages": true,
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true
            }
            """,
            value: Subclass(
                name: "Path of the Berserker",
                shortName: "Berserker",
                alias: ["Berserker"],
                source: "PHB",
                page: 49,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                edition: .legacy,
                otherSources: [Citation("TCE", page: 24)],
                referenceSources: ["DMG"],
                hasReprint: true,
                reprintedAs: ["Berserker|Barbarian|XPHB|XPHB"],
                characterClass: "Barbarian|PHB",
                features: [
                    "Path of the Berserker|Barbarian||Berserker||3",
                    "Mindless Rage|Barbarian||Berserker||6",
                ],
                tableGroups: [ClassTableGroup(columns: ["Fury"], rows: .entries([[.integer(1)]]))],
                additionalSpells: [.init(grants: [.init([.spell("Bless|PHB")], access: .prepared, level: .level(3))])],
                feats: [.init("Epic Boon", types: [.epicBoon], gains: .atLevels([19: 1]))],
                optionalFeatures: [
                    .init("Fighting Style", types: [.fighterFightingStyle], gains: .atLevels([1: 1])),
                ],
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }

    @Test
    func `Subclass with spell lists of homebrew`() throws {
        try testCodable(
            json: """
            {
                "name": "Circle of the Beast",
                "shortName": "Beast",
                "source": "HB",
                "className": "Druid",
                "classSource": "PHB",
                "subclassSpells": ["Beast Sense|PHB"],
                "subSubclassSpells": {
                    "Bear": ["Resistance|PHB"],
                    "Wolf": ["Jump|PHB"]
                }
            }
            """,
            value: Subclass(
                name: "Circle of the Beast",
                shortName: "Beast",
                source: "HB",
                characterClass: "Druid|PHB",
                spellList: [.spell("Beast Sense|PHB")],
                subSubclassSpellLists: [
                    "Bear": [.spell("Resistance|PHB")],
                    "Wolf": [.spell("Jump|PHB")],
                ],
            ),
        )
    }
}
