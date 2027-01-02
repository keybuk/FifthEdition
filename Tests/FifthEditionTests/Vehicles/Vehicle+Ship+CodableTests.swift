//
//  Vehicle+Ship+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct VehicleShipCodableTests {
    @Test
    func `Ship with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Raft",
                "source": "HB"
            }
            """,
            value: Vehicle.Ship(name: "Raft", source: "HB"),
        )
    }

    @Test
    func `Ship with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Battle Balloon",
                "source": "HB",
                "terrain": [
                    "air"
                ],
                "size": "G",
                "dimensions": [
                    "90 ft.",
                    "30 ft."
                ],
                "capCrew": 20,
                "capCrewNote": "(trained)",
                "capPassenger": 10,
                "capCargo": 1,
                "pace": 3,
                "actionThresholds": {
                    "0": 0,
                    "1": 1,
                    "2": 10
                },
                "action": [
                    "The ship takes 2 actions."
                ],
                "hull": {
                    "ac": 15,
                    "hp": 500,
                    "dt": 15
                },
                "control": [
                    {
                        "name": "Helm",
                        "ac": 18,
                        "hp": 50,
                        "entries": [
                            "Turn."
                        ]
                    }
                ],
                "movement": [
                    {
                        "name": "Propeller",
                        "ac": 12,
                        "hp": 100,
                        "speed": [
                            {
                                "mode": "air",
                                "entries": [
                                    "30 ft."
                                ]
                            }
                        ]
                    }
                ],
                "weapon": [
                    {
                        "name": "Harpoons",
                        "count": 2,
                        "entries": [
                            "Shoot."
                        ]
                    }
                ],
                "other": [
                    {
                        "name": "Bell",
                        "entries": [
                            "Ring."
                        ]
                    }
                ],
                "trait": [
                    {
                        "name": "Crash",
                        "entries": [
                            "The ship falls."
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
            value: Vehicle.Ship(
                name: "Battle Balloon",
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
                dimensions: .init(length: 90, width: 30),
                terrains: [.air],
                capacity: .init(crew: 20, crewNote: "(trained)", passengers: 10),
                cargo: .tons(1),
                pace: 3,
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
                hull: .init(armorClass: 15, hitPoints: .init(500, damageThreshold: 15)),
                actionThresholds: [0: 0, 1: 1, 2: 10],
                actions: ["The ship takes 2 actions."],
                traits: [.init("Crash", entries: ["The ship falls."])],
                controls: [.init(name: "Helm", armorClass: 18, hitPoints: .init(50), entries: ["Turn."])],
                movements: [
                    .init(
                        name: "Propeller",
                        armorClass: 12,
                        hitPoints: .init(100),
                        speeds: [.init(mode: "air", entries: ["30 ft."])],
                    ),
                ],
                weapons: [.init(name: "Harpoons", count: 2, entries: ["Shoot."])],
                otherComponents: [.init(name: "Bell", entries: ["Ring."])],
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
