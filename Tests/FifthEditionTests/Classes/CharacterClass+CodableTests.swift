//
//  CharacterClass+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CharacterClassCodableTests {
    @Test
    func `Class with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Warrior Sidekick",
                "source": "TCE"
            }
            """,
            value: CharacterClass(name: "Warrior Sidekick", source: "TCE"),
        )
    }

    @Test
    func `Class with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Monk",
                "alias": [
                    "Brawler"
                ],
                "source": "PHB",
                "otherSources": [
                    {
                        "source": "TCE",
                        "page": 48
                    }
                ],
                "referenceSources": [
                    "DMG"
                ],
                "edition": "classic",
                "isReprinted": true,
                "reprintedAs": [
                    "Monk|XPHB"
                ],
                "reskinOf": [
                    "Fighter|PHB"
                ],
                "includeSubclassesFrom": [
                    "Rogue|PHB"
                ],
                "classGroup": [
                    "warrior"
                ],
                "isSidekick": true,
                "isHero": true,
                "hd": {
                    "number": 1,
                    "faces": 8
                },
                "proficiency": [
                    "str",
                    "dex"
                ],
                "classTableGroups": [
                    {
                        "colLabels": [
                            "Focus Points"
                        ],
                        "rows": [
                            [
                                1
                            ]
                        ]
                    }
                ],
                "startingProficiencies": {
                    "tools": [
                        "one type of {@item artisan's tools|PHB}"
                    ]
                },
                "startingEquipment": {
                    "additionalFromBackground": true,
                    "default": [
                        "10 {@item dart|phb|darts}"
                    ]
                },
                "requirements": {
                    "wis": 15
                },
                "primaryAbility": [
                    {
                        "dex": true,
                        "wis": true
                    }
                ],
                "multiclassing": {
                    "requirements": {
                        "dex": 13,
                        "wis": 13
                    }
                },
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
                "itemMasteries": true,
                "itemMasteriesProgression": {
                    "1": 2,
                    "4": 3
                },
                "classFeatures": [
                    "Unarmored Defense|Monk||1",
                    {
                        "classFeature": "Monastic Tradition|Monk||3",
                        "gainSubclassFeature": true
                    }
                ],
                "subclassTitle": "Monastic Tradition",
                "page": 76,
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
            value: CharacterClass(
                name: "Monk",
                alias: ["Brawler"],
                source: "PHB",
                page: 76,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                edition: .legacy,
                otherSources: [Citation("TCE", page: 48)],
                referenceSources: ["DMG"],
                hasReprint: true,
                reprintedAs: ["Monk|XPHB"],
                primaryAbility: [[.dexterity, .wisdom]],
                hitDie: .d8,
                savingThrows: [.strength, .dexterity],
                startingProficiencies: .init(tools: ["one type of {@item artisan's tools|PHB}"]),
                startingEquipment: .init(isInAdditionToBackground: true, items: ["10 {@item dart|phb|darts}"]),
                requirements: .init(abilities: [.wisdom: 15]),
                multiclassing: .init(requirements: .init(abilities: [.dexterity: 13, .wisdom: 13])),
                classGroups: [.warrior],
                isSidekick: true,
                isHero: true,
                reskinOf: ["Fighter|PHB"],
                subclassesFrom: ["Rogue|PHB"],
                subclassTitle: "Monastic Tradition",
                features: [
                    "Unarmored Defense|Monk||1",
                    .init("Monastic Tradition|Monk||3", subclassGain: .placeholder),
                ],
                tableGroups: [ClassTableGroup(columns: ["Focus Points"], rows: .entries([[.integer(1)]]))],
                additionalSpells: [.init(grants: [.init([.spell("Bless|PHB")], access: .prepared, level: .level(3))])],
                feats: [.init("Epic Boon", types: [.epicBoon], gains: .atLevels([19: 1]))],
                optionalFeatures: [
                    .init("Fighting Style", types: [.fighterFightingStyle], gains: .atLevels([1: 1])),
                ],
                weaponMasteries: [1: 2, 4: 3],
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }

    @Test
    func `Class with a choice of primary ability`() throws {
        try testCodable(
            json: """
            {
                "name": "Fighter",
                "source": "XPHB",
                "primaryAbility": [
                    {
                        "str": true
                    },
                    {
                        "dex": true
                    }
                ]
            }
            """,
            value: CharacterClass(name: "Fighter", source: "XPHB", primaryAbility: [[.strength], [.dexterity]]),
        )
    }

    @Test
    func `Class with properties used by homebrew`() throws {
        try testCodable(
            json: """
            {
                "name": "Lycanthrope",
                "source": "HB",
                "classSpells": ["Moonbeam|PHB"],
                "requirementsSpecial": "{@disease Curse of Lycanthropy}"
            }
            """,
            value: CharacterClass(
                name: "Lycanthrope",
                source: "HB",
                otherRequirements: "{@disease Curse of Lycanthropy}",
                spellList: [.spell("Moonbeam|PHB")],
            ),
        )
    }

    @Test
    func `More than one hit die throws`() {
        let json = """
        {
            "name": "Barbarian",
            "source": "XPHB",
            "hd": {
                "number": 2,
                "faces": 6
            }
        }
        """
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(CharacterClass.self, from: Data(json.utf8))
        }
    }
}
