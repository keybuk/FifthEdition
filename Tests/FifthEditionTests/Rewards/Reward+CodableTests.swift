//
//  Reward+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct RewardCodableTests {
    @Test
    func `Reward with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Charm of Feather Falling",
                "source": "DMG",
                "type": "Charm",
                "entries": [
                    "You fall, but gently."
                ]
            }
            """,
            value: Reward(
                name: "Charm of Feather Falling",
                source: "DMG",
                type: .charm,
                entries: ["You fall, but gently."],
            ),
        )
    }

    @Test
    func `Reward that is a copy`() throws {
        try testCodable(
            json: """
            {
                "name": "Charm of Falling",
                "source": "HB",
                "type": "Charm",
                "entries": [
                    "You fall."
                ],
                "_copyOf": {
                    "name": "Charm of Feather Falling",
                    "source": "DMG"
                }
            }
            """,
            value: Reward(
                name: "Charm of Falling",
                source: "HB",
                copyOf: "Charm of Feather Falling|DMG",
                type: .charm,
                entries: ["You fall."],
            ),
        )
    }

    @Test
    func `Reward with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Draconic Senses",
                "source": "FTD",
                "otherSources": [
                    {
                        "source": "HB",
                        "page": 7
                    }
                ],
                "referenceSources": [
                    "DSotDQ"
                ],
                "page": 29,
                "legacy": true,
                "reprintedAs": [
                    "Draconic Senses|HB"
                ],
                "type": "Draconic Gift",
                "abilityEntry": "Your Wisdom score increases by 2.",
                "rarity": "very rare",
                "additionalSpells": [
                    {
                        "known": {
                            "_": [
                                "light|xphb#c"
                            ]
                        }
                    }
                ],
                "entries": [
                    "You smell gold."
                ],
                "seeAlsoFacility": [
                    "observatory|xdmg",
                    "lighthouse|au"
                ],
                "hasFluff": true,
                "hasFluffImages": true
            }
            """,
            value: Reward(
                name: "Draconic Senses",
                source: "FTD",
                page: 29,
                isLegacy: true,
                otherSources: [Citation("HB", page: 7)],
                referenceSources: ["DSotDQ"],
                reprintedAs: ["Draconic Senses|HB"],
                type: .draconicGift,
                rarity: .veryRare,
                abilityScoreAdjustment: "Your Wisdom score increases by 2.",
                entries: ["You smell gold."],
                seeAlsoFacilities: ["observatory|xdmg", "lighthouse|au"],
                additionalSpells: [
                    AdditionalSpells(grants: [.init([.spell("light|xphb", level: 0)], access: .known)]),
                ],
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }

    @Test
    func `Reward with a type used by homebrew`() throws {
        try testCodable(
            json: """
            {
                "name": "Tingle",
                "source": "HB",
                "type": "SpideySense",
                "entries": []
            }
            """,
            value: Reward(name: "Tingle", source: "HB", type: .init(rawValue: "SpideySense"), entries: []),
        )
    }

    @Test
    func `Facility without a source is from the 2024 Dungeon Master's Guide`() throws {
        let json = """
        {"name": "Tingle", "source": "HB", "type": "Charm", "entries": [], "seeAlsoFacility": ["arcane study"]}
        """
        let reward = try JSONDecoder().decode(Reward.self, from: Data(json.utf8))
        #expect(reward.seeAlsoFacilities == ["arcane study|xdmg"])
    }
}
