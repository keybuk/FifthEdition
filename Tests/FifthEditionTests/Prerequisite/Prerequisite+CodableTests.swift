//
//  Prerequisite+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct PrerequisiteCodableTests {
    @Test
    func `Level`() throws {
        try testCodable(
            json: """
            {
                "level": 4
            }
            """,
            value: Prerequisite(level: 4),
        )
    }

    @Test
    func `Pact and patron`() throws {
        try testCodable(
            json: """
            {
                "pact": "Blade",
                "patron": "The Hexblade"
            }
            """,
            value: Prerequisite(pact: .blade, patron: .hexblade),
        )
    }

    @Test
    func `Feats`() throws {
        try testCodable(
            json: """
            {
                "feat": [
                    "spellfire spark|frhof",
                    "initiate of high sorcery|dsotdq|initiate of high sorcery (nuitari)"
                ]
            }
            """,
            value: Prerequisite(feats: [
                .init("Spellfire Spark|FRHoF"),
                .init("Initiate of High Sorcery|DSotDQ", displayName: "initiate of high sorcery (nuitari)"),
            ]),
        )
    }

    @Test
    func `Feat categories`() throws {
        try testCodable(
            json: """
            {
                "featCategory": [
                    "FS",
                    {
                        "category": "O",
                        "count": 2
                    }
                ],
                "exclusiveFeatCategory": [
                    "D"
                ]
            }
            """,
            value: Prerequisite(
                featCategories: [.init(.fightingStyle), .init(.origin, count: 2)],
                exclusiveFeatCategories: [.dragonmark],
            ),
        )
    }

    @Test
    func `Optional features`() throws {
        try testCodable(
            json: """
            {
                "optionalfeature": [
                    "pact of the legion|wow"
                ]
            }
            """,
            value: Prerequisite(optionalFeatures: [.init("Pact of the Legion|WoW")]),
        )
    }

    @Test
    func `Features`() throws {
        try testCodable(
            json: """
            {
                "feature": [
                    "Spellcasting",
                    "Pact Magic"
                ]
            }
            """,
            value: Prerequisite(features: ["Spellcasting", "Pact Magic"]),
        )
    }

    @Test
    func `Items`() throws {
        try testCodable(
            json: """
            {
                "item": [
                    "A suit of armor (requires attunement)"
                ]
            }
            """,
            value: Prerequisite(items: ["A suit of armor (requires attunement)"]),
        )
    }

    @Test
    func `Item types and properties`() throws {
        try testCodable(
            json: """
            {
                "itemType": [
                    "M|XPHB"
                ],
                "itemProperty": [
                    "F",
                    "L"
                ]
            }
            """,
            value: Prerequisite(
                itemTypes: [Sourced(.meleeWeapon, source: "XPHB")],
                itemProperties: [Sourced(.finesse), Sourced(.light)],
            ),
        )
    }

    @Test
    func `No item properties`() throws {
        try testCodable(
            json: """
            {
                "itemProperty": null
            }
            """,
            value: Prerequisite(itemProperties: []),
        )
    }

    @Test
    func `Other`() throws {
        try testCodable(
            json: """
            {
                "other": "No other dragonmark"
            }
            """,
            value: Prerequisite(other: "No other dragonmark"),
        )
    }

    @Test
    func `Other with a summary`() throws {
        try testCodable(
            json: """
            {
                "otherSummary": {
                    "entry": "Renown 25+ with a Dragonmarked House",
                    "entrySummary": "House Renown 25+"
                }
            }
            """,
            value: Prerequisite(other: .init("Renown 25+ with a Dragonmarked House", summary: "House Renown 25+")),
        )
    }

    @Test
    func `Species`() throws {
        try testCodable(
            json: """
            {
                "race": [
                    {
                        "name": "elf",
                        "subrace": "drow"
                    },
                    {
                        "name": "small race",
                        "displayEntry": "a Small race"
                    }
                ]
            }
            """,
            value: Prerequisite(species: [
                .init("elf", subspecies: "drow"),
                .init("small race", text: "a Small race"),
            ]),
        )
    }

    @Test
    func `Backgrounds`() throws {
        try testCodable(
            json: """
            {
                "background": [
                    {
                        "name": "Rune Carver",
                        "displayEntry": "{@background Rune Carver|BGG}"
                    }
                ]
            }
            """,
            value: Prerequisite(backgrounds: [.init("Rune Carver", text: "{@background Rune Carver|BGG}")]),
        )
    }

    @Test
    func `Any of several ability scores`() throws {
        try testCodable(
            json: """
            {
                "ability": [
                    {
                        "int": 13
                    },
                    {
                        "wis": 13
                    }
                ]
            }
            """,
            value: Prerequisite(abilities: [[.intelligence: 13], [.wisdom: 13]]),
        )
    }

    @Test
    func `All of several ability scores`() throws {
        try testCodable(
            json: """
            {
                "ability": [
                    {
                        "dex": 13,
                        "wis": 13
                    }
                ]
            }
            """,
            value: Prerequisite(abilities: [[.dexterity: 13, .wisdom: 13]]),
        )
    }

    @Test
    func `Spellcasting feature`() throws {
        try testCodable(
            json: """
            {
                "spellcastingFeature": true
            }
            """,
            value: Prerequisite(spellcasting: .feature),
        )
    }

    @Test
    func `Spellcasting or Pact Magic feature`() throws {
        try testCodable(
            json: """
            {
                "spellcasting2020": true
            }
            """,
            value: Prerequisite(spellcasting: .featureOrPactMagic),
        )
    }

    @Test
    func `Any spellcasting`() throws {
        try testCodable(
            json: """
            {
                "spellcasting": true
            }
            """,
            value: Prerequisite(spellcasting: .any),
        )
    }

    @Test
    func `Spellcasting that prepares spells`() throws {
        try testCodable(
            json: """
            {
                "spellcastingPrepared": true
            }
            """,
            value: Prerequisite(spellcasting: .preparation),
        )
    }

    @Test
    func `Any spellcasting focus`() throws {
        try testCodable(
            json: """
            {
                "spellcastingFocus": true
            }
            """,
            value: Prerequisite(spellcastingFocuses: [.any]),
        )
    }

    @Test
    func `Spellcasting focuses`() throws {
        try testCodable(
            json: """
            {
                "spellcastingFocus": [
                    "holy",
                    "druid",
                    "artisansTool"
                ]
            }
            """,
            value: Prerequisite(spellcastingFocuses: [.artisansTools, .druidic, .holySymbol]),
        )
    }

    @Test
    func `Psionics`() throws {
        try testCodable(
            json: """
            {
                "psionics": true
            }
            """,
            value: Prerequisite(isPsionic: true),
        )
    }

    @Test
    func `Expertise`() throws {
        try testCodable(
            json: """
            {
                "expertise": [
                    {
                        "skill": true
                    }
                ]
            }
            """,
            value: Prerequisite(expertise: .skill),
        )
    }

    @Test
    func `Alignment`() throws {
        try testCodable(
            json: """
            {
                "alignment": [
                    "L",
                    "G"
                ]
            }
            """,
            value: Prerequisite(alignments: [.lawfulGood]),
        )
    }

    @Test
    func `Campaign, culture, membership and group`() throws {
        try testCodable(
            json: """
            {
                "campaign": [
                    "Eberron"
                ],
                "culture": [
                    "Elven"
                ],
                "membership": [
                    "Harpers"
                ],
                "group": [
                    "mage",
                    "priest"
                ]
            }
            """,
            value: Prerequisite(
                campaigns: [.eberron],
                cultures: ["Elven"],
                classGroups: [.mage, .priest],
                memberships: [.harpers],
            ),
        )
    }

    @Test
    func `Note`() throws {
        try testCodable(
            json: """
            {
                "level": 1,
                "note": "Draw a different card."
            }
            """,
            value: Prerequisite(level: 1, note: "Draw a different card."),
        )
    }

    @Test
    func `Source of a feat defaults to the Player's Handbook`() throws {
        try testCodable(
            json: """
            {
                "feat": [
                    "lucky"
                ]
            }
            """,
            value: Prerequisite(feats: [.init("Lucky|PHB")]),
            encodedJson: """
            {
                "feat": [
                    "lucky|phb"
                ]
            }
            """,
        )
    }

    @Test
    func `Unknown key throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Prerequisite.self, from: Data(#"{"shoeSize": 9}"#.utf8))
        }
    }
}
