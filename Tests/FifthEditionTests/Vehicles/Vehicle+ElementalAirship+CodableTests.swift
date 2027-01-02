//
//  Vehicle+ElementalAirship+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct VehicleElementalAirshipCodableTests {
    @Test
    func `ElementalAirship with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Test Ship",
                "source": "HB"
            }
            """,
            value: Vehicle.ElementalAirship(name: "Test Ship", source: "HB"),
        )
    }

    @Test
    func `ElementalAirship with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Test Ship",
                "source": "HB",
                "terrain": [
                    "air",
                    "space"
                ],
                "capCrew": 12,
                "capCrewNote": "(plus a pilot)",
                "capPassenger": 4,
                "capCargo": 150,
                "pace": {
                    "fly": "4½"
                },
                "speed": {
                    "fly": 35
                },
                "hull": {
                    "ac": 15,
                    "acFrom": [
                        "wood"
                    ],
                    "hp": 300,
                    "dt": 20
                },
                "cost": 5000000,
                "weapon": [
                    {
                        "name": "Ballista",
                        "entries": [
                            "Fire it."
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
                "station": [
                    {
                        "name": "Helm",
                        "entries": [
                            "Steer."
                        ]
                    }
                ]
            }
            """,
            value: Vehicle.ElementalAirship(
                name: "Test Ship",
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
                terrains: [.air, .space],
                capacity: .init(crew: 12, crewNote: "(plus a pilot)", passengers: 4),
                cargo: .tons(150),
                paces: [.fly: 4.5],
                speeds: [.fly: [.speed(35)]],
                hull: .init(armorClass: 15, materials: ["wood"], hitPoints: .init(300, damageThreshold: 20)),
                cost: .copper(5_000_000),
                stations: [.init(name: "Helm", entries: ["Steer."])],
                weapons: [.init(name: "Ballista", entries: ["Fire it."])],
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
