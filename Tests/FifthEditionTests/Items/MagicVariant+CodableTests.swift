//
//  MagicVariant+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct MagicVariantCodableTests {
    @Test
    func `Magic variant with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "+1 Sword",
                "referenceSources": [
                    "CoA"
                ],
                "edition": "classic",
                "type": "GV|DMG",
                "requires": [
                    {
                        "type": "M|XPHB",
                        "sword": true
                    }
                ],
                "excludes": {
                    "name": [
                        "Longsword",
                        "Rapier"
                    ],
                    "net": true,
                    "customProperties": {
                        "Broken": true,
                        "Rank": 3
                    }
                },
                "ammo": true,
                "entries": [
                    "You have a +1 bonus."
                ],
                "inherits": {
                    "namePrefix": "+1 ",
                    "nameSuffix": " of Doom",
                    "nameRemove": " Sword",
                    "source": "DMG",
                    "page": 213,
                    "rarity": "uncommon",
                    "valueExpression": "[[baseItem.value]] + 50000",
                    "weightExpression": "[[baseItem.weight]] * 2",
                    "barding": true,
                    "propertyAdd": [
                        "Evo|AU"
                    ],
                    "stealth": false,
                    "strength": null,
                    "bonusWeapon": "+1",
                    "entries": [
                        "You have a {=bonusWeapon} bonus."
                    ],
                    "customProperties": {
                        "Forged": true
                    }
                },
                "hasFluff": true,
                "hasFluffImages": true,
                "customProperties": {
                    "Maker": "Nobody"
                }
            }
            """,
            value: MagicVariant(
                type: Sourced(.genericVariant, source: "DMG"),
                isAmmunition: true,
                requirements: [.init(type: Sourced(.meleeWeapon, source: "XPHB"), kinds: [.sword])],
                exclusions: [
                    .init(names: ["Longsword", "Rapier"]),
                    .init(kinds: [.net]),
                    .init(customProperties: ["Broken": true]),
                    .init(customProperties: ["Rank": 3]),
                ],
                customProperties: ["Maker": "Nobody"],
                namePrefix: "+1 ",
                nameSuffix: " of Doom",
                nameRemoved: " Sword",
                costChange: .adding(50000),
                weightChange: .multiplying(2),
                addedProperties: [Sourced(.evolvingItem, source: "AU")],
                removesStealthDisadvantage: true,
                removesStrengthRequirement: true,
                isBarding: true,
                inherited: Item(
                    name: "+1 Sword",
                    source: "DMG",
                    page: 213,
                    referenceSources: ["CoA"],
                    edition: .legacy,
                    rarity: .uncommon,
                    bonuses: [.weapons: 1],
                    customProperties: ["Forged": true],
                    entries: ["You have a {=bonusWeapon} bonus."],
                    hasFluff: true,
                    hasFluffImages: true,
                ),
                entries: ["You have a +1 bonus."],
            ),
        )
    }

    @Test
    func `Magic variant that is a copy`() throws {
        try testCodable(
            json: """
            {
                "name": "Weapon of Doom",
                "requires": [],
                "inherits": {
                    "source": "HB"
                },
                "_copyOf": {
                    "name": "Weapon of Warning",
                    "source": "DMG"
                }
            }
            """,
            value: MagicVariant(
                copyOf: "Weapon of Warning|DMG",
                requirements: [],
                inherited: Item(name: "Weapon of Doom", source: "HB"),
            ),
        )
    }

    @Test
    func `Magic variant with few properties`() throws {
        try testCodable(
            json: """
            {
                "name": "+1 Shield",
                "requires": [
                    {
                        "type": "S"
                    }
                ],
                "inherits": {
                    "source": "DMG",
                    "rarity": "uncommon"
                }
            }
            """,
            value: MagicVariant(
                requirements: [.init(type: Sourced(.shield))],
                inherited: Item(name: "+1 Shield", source: "DMG", rarity: .uncommon),
            ),
        )
    }

    @Test
    func `Unknown change to an amount`() {
        let json = #"{"name": "Odd", "requires": [], "inherits": {"source": "HB", "valueExpression": "1d6"}}"#
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(MagicVariant.self, from: Data(json.utf8))
        }
    }
}
