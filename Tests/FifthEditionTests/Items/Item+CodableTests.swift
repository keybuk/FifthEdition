//
//  Item+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ItemCodableTests {
    @Test
    func `Item with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Rope",
                "source": "PHB",
                "entries": [
                    "It is rope."
                ]
            }
            """,
            value: Item(name: "Rope", source: "PHB", entries: ["It is rope."]),
        )
    }

    @Test
    func `Item that is a copy`() throws {
        try testCodable(
            json: """
            {
                "name": "Clothesline",
                "source": "HB",
                "entries": [
                    "It is still rope."
                ],
                "_copyOf": {
                    "name": "Rope",
                    "source": "PHB"
                }
            }
            """,
            value: Item(name: "Clothesline", source: "HB", copyOf: "Rope|PHB", entries: ["It is still rope."]),
        )
    }

    @Test
    func `Item made by a magic variant`() throws {
        try testCodable(
            json: """
            {
                "name": "+1 Rope",
                "source": "HB",
                "baseItem": "rope|phb",
                "entries": [
                    "It is better rope."
                ],
                "_magicVariant": {
                    "name": "+1 Gear",
                    "source": "HB"
                }
            }
            """,
            value: Item(
                name: "+1 Rope",
                source: "HB",
                magicVariant: "+1 Gear|HB",
                classification: .init(baseItem: "Rope|PHB"),
                entries: ["It is better rope."],
            ),
        )
    }

    @Test
    func `Item with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Mask of Doom",
                "alias": [
                    "Doomface"
                ],
                "group": [
                    "Masks"
                ],
                "edition": "one",
                "rarity": "very rare",
                "source": "HB",
                "otherSources": [
                    {
                        "source": "PL"
                    }
                ],
                "referenceSources": [
                    "DMG"
                ],
                "additionalSources": [
                    {
                        "source": "XGE",
                        "page": 79
                    }
                ],
                "legacy": true,
                "page": 23,
                "reprintedAs": [
                    "Mask of Doom|XDMG"
                ],
                "curse": true,
                "detail1": "green",
                "detail2": "Beasts",
                "tier": "major",
                "sentient": true,
                "optionalfeatures": [
                    "replicate magic item|tce"
                ],
                "classFeatures": [
                    "replicate magic item|artificer|efa|2|efa"
                ],
                "grantsProficiency": true,
                "grantsLanguage": true,
                "miscTags": [
                    "TT"
                ],
                "lootTables": [
                    "magic item table i|dmg"
                ],
                "entries": [
                    "It stares."
                ],
                "additionalEntries": [
                    "It blinks."
                ],
                "hasRefs": true,
                "hasFluff": true,
                "hasFluffImages": true,
                "customProperties": {
                    "Maker": "Nobody"
                },
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true
            }
            """,
            value: Item(
                name: "Mask of Doom",
                alias: ["Doomface"],
                groups: ["Masks"],
                source: "HB",
                page: 23,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                isLegacy: true,
                otherSources: [Citation("PL")],
                additionalSources: [Citation("XGE", page: 79)],
                referenceSources: ["DMG"],
                reprintedAs: ["Mask of Doom|XDMG"],
                edition: .modern,
                rarity: .veryRare,
                tier: .major,
                isCursed: true,
                isSentient: true,
                customProperties: ["Maker": "Nobody"],
                entries: ["It stares."],
                additionalEntries: ["It blinks."],
                hasReferences: true,
                primaryDetail: "green",
                secondaryDetail: "Beasts",
                classFeatures: ["replicate magic item|artificer|efa|2|efa"],
                givesLanguage: true,
                givesProficiency: true,
                lootTables: ["Magic Item Table I|DMG"],
                optionalFeatures: ["Replicate Magic Item|TCE"],
                traits: [.trinket],
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }

    @Test
    func `Identifiers without a source have the usual one`() throws {
        let json = """
        {
            "name": "Deck of Doom",
            "source": "HB",
            "optionalfeatures": ["replicate magic item"],
            "lootTables": ["Magic Item Table I"]
        }
        """
        let item = try JSONDecoder().decode(Item.self, from: Data(json.utf8))

        #expect(item.optionalFeatures == ["Replicate Magic Item|PHB"])
        #expect(item.lootTables == ["Magic Item Table I|DMG"])
    }
}

struct ItemEditionTests {
    @Test
    func `Edition that is given`() {
        #expect(Item(name: "Dagger", source: "PHB", edition: .legacy).edition == .legacy)
    }

    @Test
    func `Edition that is set`() {
        var item = Item(name: "Dagger", source: "PHB")
        item.edition = .legacy

        #expect(item.edition == .legacy)
    }

    @Test
    func `Edition of an item that is reprinted`() {
        #expect(Item(name: "Dagger", source: "PHB", reprintedAs: ["Dagger|XPHB"]).edition == .legacy)
    }

    @Test
    func `Edition of an item that isn't reprinted`() {
        #expect(Item(name: "Dagger", source: "XPHB").edition == .modern)
    }
}
