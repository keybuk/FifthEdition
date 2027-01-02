//
//  Background+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct BackgroundCodableTests {
    @Test
    func `Background with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Acolyte",
                "source": "XPHB",
                "edition": "one",
                "entries": [
                    "You served in a temple."
                ]
            }
            """,
            value: Background(name: "Acolyte", source: "XPHB", edition: .modern, entries: ["You served in a temple."]),
        )
    }

    @Test
    func `Background that is a copy`() throws {
        try testCodable(
            json: """
            {
                "name": "Veteran",
                "source": "HB",
                "entries": [
                    "You served in an army."
                ],
                "_copyOf": {
                    "name": "Soldier",
                    "source": "PHB"
                }
            }
            """,
            value: Background(
                name: "Veteran",
                source: "HB",
                copyOf: "Soldier|PHB",
                entries: ["You served in an army."],
            ),
        )
    }

    @Test
    func `Legacy background`() throws {
        try testCodable(
            json: """
            {
                "name": "Acolyte",
                "source": "PHB",
                "entries": [
                    "You served in a temple."
                ]
            }
            """,
            value: Background(name: "Acolyte", source: "PHB", entries: ["You served in a temple."]),
        )
    }

    @Test
    func `Background with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Acolyte",
                "source": "XPHB",
                "page": 178,
                "reprintedAs": [
                    "Acolyte|HB"
                ],
                "edition": "one",
                "prerequisite": [
                    {
                        "campaign": [
                            "Planescape"
                        ]
                    }
                ],
                "skillProficiencies": [
                    {
                        "insight": true
                    }
                ],
                "toolProficiencies": [
                    {
                        "anyArtisansTool": 1
                    }
                ],
                "languageProficiencies": [
                    {
                        "any": 1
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
                "feats": [
                    {
                        "magic initiate; cleric|xphb": true
                    }
                ],
                "entries": [
                    "You served in a temple."
                ],
                "additionalSources": [
                    {
                        "source": "SCAG",
                        "page": 115
                    }
                ],
                "otherSources": [
                    {
                        "source": "PL"
                    }
                ],
                "referenceSources": [
                    "DMG"
                ],
                "startingEquipment": [
                    {
                        "A": [
                            "robe|xphb"
                        ],
                        "B": [
                            {
                                "value": 5000
                            }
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
                "ability": [
                    {
                        "wis": 1
                    }
                ],
                "fromFeature": {
                    "additionalSpells": true,
                    "feats": true
                },
                "hasFluff": true,
                "hasFluffImages": true,
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true
            }
            """,
            value: Background(
                name: "Acolyte",
                source: "XPHB",
                page: 178,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                otherSources: [Citation("PL")],
                additionalSources: [Citation("SCAG", page: 115)],
                referenceSources: ["DMG"],
                reprintedAs: ["Acolyte|HB"],
                edition: .modern,
                prerequisites: [Prerequisite(campaigns: [.planescape])],
                entries: ["You served in a temple."],
                abilityScoreIncreases: [AbilityScoreIncrease([.wisdom: 1])],
                additionalSpells: [
                    AdditionalSpells(grants: [.init([.spell("light|xphb", level: 0)], access: .known)]),
                ],
                armorProficiencies: [Proficiencies([.category(.heavy)])],
                feats: [AdditionalFeats(["magic initiate; cleric|xphb"])],
                fromFeature: [.additionalSpells, .feats],
                languageProficiencies: [Proficiencies(choices: [.init(from: [.group(.any)])])],
                skillProficiencies: [Proficiencies([.insight])],
                skillToolLanguageProficiencies: [
                    Proficiencies(choices: [.init(from: [.group(.skill), .group(.tool)], count: 3)]),
                ],
                startingEquipment: [.choice(["A": [.init(.item("robe|xphb"))], "B": [.init(.coins(5000))]])],
                toolProficiencies: [Proficiencies(choices: [.init(from: [.group(.artisansTools)])])],
                weaponMasteries: .init(progression: [1: 2]),
                weaponProficiencies: [WeaponProficiencies([.firearms])],
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }

    @Test
    func `Unknown property from the feature throws`() {
        let json = #"{"name": "Acolyte", "source": "PHB", "entries": [], "fromFeature": {"size": true}}"#
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Background.self, from: Data(json.utf8))
        }
    }
}

struct BackgroundPublishedContentTests {
    @Test
    func `Edition is legacy unless the background states one`() {
        #expect(Background(name: "Acolyte", source: "PHB", entries: []).edition == .legacy)

        let background: any PublishedContent = Background(
            name: "Acolyte",
            source: "XPHB",
            reprintedAs: ["Acolyte|HB"],
            edition: .modern,
            entries: [],
        )
        #expect(background.edition == .modern)
    }
}
