//
//  Vehicle+InfernalWarMachine+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct VehicleInfernalWarMachineCodableTests {
    @Test
    func `War machine with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Tormentor",
                "source": "HB"
            }
            """,
            value: Vehicle.InfernalWarMachine(name: "Tormentor", source: "HB"),
        )
    }

    @Test
    func `War machine with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Demon Grinder",
                "source": "HB",
                "terrain": [
                    "land"
                ],
                "size": "G",
                "weight": 12000,
                "capCreature": 8,
                "capCargo": 2000,
                "speed": 100,
                "ac": 19,
                "hp": {
                    "hp": 200,
                    "dt": 10,
                    "mt": 20
                },
                "trait": [
                    {
                        "name": "Prone Deficiency",
                        "entries": [
                            "It rolls."
                        ]
                    }
                ],
                "actionStation": [
                    {
                        "name": "Helm",
                        "entries": [
                            "Drive."
                        ]
                    }
                ],
                "reaction": [
                    {
                        "name": "Juke",
                        "entries": [
                            "Dodge."
                        ]
                    }
                ],
                "page": 1000,
                "otherSources": [
                    {
                        "source": "HB2"
                    }
                ],
                "referenceSources": [
                    "HB3"
                ],
                "reprintedAs": [
                    "Thing|HB4"
                ],
                "legacy": true,
                "token": {
                    "name": "Boat",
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
                "hasToken": true,
                "hasFluff": true,
                "hasFluffImages": true,
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true,
                "str": 18,
                "dex": 10,
                "con": 16,
                "int": 0,
                "wis": 0,
                "cha": 0,
                "vulnerable": [
                    "fire"
                ],
                "resist": [
                    "piercing"
                ],
                "immune": [
                    "poison"
                ],
                "conditionImmune": [
                    "blinded"
                ]
            }
            """,
            value: Vehicle.InfernalWarMachine(
                name: "Demon Grinder",
                source: "HB",
                page: 1000,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                isLegacy: true,
                otherSources: ["HB2"],
                referenceSources: ["HB3"],
                reprintedAs: ["Thing|HB4"],
                size: .gargantuan,
                weight: .pounds(12000),
                terrains: [.land],
                creatureCapacity: 8,
                cargo: .pounds(2000),
                armorClass: 19,
                hitPoints: .init(200, damageThreshold: 10, mishapThreshold: 20),
                speed: 100,
                abilities: [
                    .strength: 18,
                    .dexterity: 10,
                    .constitution: 16,
                    .intelligence: 0,
                    .wisdom: 0,
                    .charisma: 0,
                ],
                damageVulnerabilities: [.damage(.fire)],
                damageResistances: [.damage(.piercing)],
                damageImmunities: [.damage(.poison)],
                conditionImmunities: [.condition(.blinded)],
                traits: [.init("Prone Deficiency", entries: ["It rolls."])],
                actionStations: [.init("Helm", entries: ["Drive."])],
                reactions: [.init("Juke", entries: ["Dodge."])],
                hasToken: true,
                tokenCredit: "An artist",
                isTokenCustom: true,
                token: CreatureToken(name: "Boat", source: "DMG"),
                tokenHref: .url(#require(URL(string: "https://example.com/token.webp"))),
                tokenHref3D: .url(#require(URL(string: "https://example.com/token.glb"))),
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }
}
