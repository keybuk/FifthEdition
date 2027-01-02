//
//  Object+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ObjectCodableTests {
    @Test
    func `Object with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Barrel",
                "source": "HB",
                "size": [
                    "M"
                ],
                "objectType": "U",
                "hp": 18
            }
            """,
            value: Object(name: "Barrel", source: "HB", type: .unknown, size: [.medium], hitPoints: .fixed(18)),
        )
    }

    @Test
    func `Object with special values`() throws {
        try testCodable(
            json: """
            {
                "name": "Generic Object",
                "source": "DMG",
                "size": [
                    "V"
                ],
                "objectType": "GEN",
                "ac": {
                    "special": "Varies (see below)"
                },
                "hp": {
                    "special": "Varies (see below)"
                },
                "immune": [
                    {
                        "special": "Varies (see below)"
                    }
                ]
            }
            """,
            value: Object(
                name: "Generic Object",
                source: "DMG",
                type: .generic,
                size: [.varies],
                armorClass: .special("Varies (see below)"),
                hitPoints: .special("Varies (see below)"),
                damageImmunities: [.special("Varies (see below)")],
            ),
        )
    }

    @Test
    func `Object with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Animated Statue",
                "source": "HB",
                "page": 255,
                "reprintedAs": [
                    "Statue|HB2"
                ],
                "size": [
                    "L"
                ],
                "creatureType": "construct",
                "objectType": "SW",
                "str": 18,
                "dex": 10,
                "con": 16,
                "int": 3,
                "wis": 8,
                "cha": 1,
                "ac": 15,
                "hp": 50,
                "speed": {
                    "walk": 30
                },
                "senses": [
                    "blindsight 10 ft."
                ],
                "resist": [
                    "piercing"
                ],
                "conditionImmune": [
                    "blinded"
                ],
                "immune": [
                    "poison"
                ],
                "vulnerable": [
                    "fire"
                ],
                "entries": [
                    "A statue that walks."
                ],
                "actionEntries": [
                    "It hits you."
                ],
                "token": {
                    "name": "Ballista",
                    "source": "DMG"
                },
                "tokenHref": {
                    "type": "external",
                    "url": "https://example.com/token.webp"
                },
                "tokenHref3d": {
                    "type": "external",
                    "url": "https://example.com/token.glb"
                },
                "tokenCredit": "An artist",
                "tokenCustom": true,
                "foundryTokenScale": 2,
                "altArt": [
                    {
                        "name": "Statue (Top-Down)",
                        "source": "HB"
                    }
                ],
                "isNpc": true,
                "hasToken": true,
                "hasFluff": true,
                "hasFluffImages": true,
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true
            }
            """,
            value: Object(
                name: "Animated Statue",
                isNPC: true,
                source: "HB",
                page: 255,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                reprintedAs: ["Statue|HB2"],
                type: .siegeWeapon,
                creatureType: [.construct],
                size: [.large],
                armorClass: 15,
                hitPoints: .fixed(50),
                speeds: 30,
                abilities: [
                    .strength: 18,
                    .dexterity: 10,
                    .constitution: 16,
                    .intelligence: 3,
                    .wisdom: 8,
                    .charisma: 1,
                ],
                senses: [.sense(.blindsight, range: 10)],
                damageVulnerabilities: [.damage(.fire)],
                damageResistances: [.damage(.piercing)],
                damageImmunities: [.damage(.poison)],
                conditionImmunities: [.condition(.blinded)],
                entries: ["A statue that walks."],
                actionEntries: ["It hits you."],
                hasToken: true,
                tokenCredit: "An artist",
                isTokenCustom: true,
                token: CreatureToken(name: "Ballista", source: "DMG"),
                tokenHref: .url(#require(URL(string: "https://example.com/token.webp"))),
                tokenHref3D: .url(#require(URL(string: "https://example.com/token.glb"))),
                foundryTokenScale: 2,
                art: [ArtItem(name: "Statue (Top-Down)", source: "HB")],
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }
}
