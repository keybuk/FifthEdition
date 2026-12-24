//
//  VehicleUpgrade+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct VehicleUpgradeCodableTests {
    @Test
    func `Upgrade with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Smooth Sails",
                "entries": [
                    "Faster."
                ],
                "source": "HB",
                "upgradeType": [
                    "SHP:M"
                ]
            }
            """,
            value: VehicleUpgrade(name: "Smooth Sails", source: "HB", types: [.shipMovement], entries: ["Faster."]),
        )
    }

    @Test
    func `Upgrade with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Soul Cannon",
                "source": "HB",
                "entries": [
                    "Boom."
                ],
                "upgradeType": [
                    "IWM:W"
                ],
                "cost": 100000,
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
                "hasFluff": true,
                "hasFluffImages": true,
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true
            }
            """,
            value: VehicleUpgrade(
                name: "Soul Cannon",
                source: "HB",
                page: 1000,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                isLegacy: true,
                otherSources: [Source("HB2")],
                referenceSources: ["HB3"],
                reprintedAs: ["Thing|HB4"],
                types: [.warMachineWeapon],
                cost: .copper(100_000),
                entries: ["Boom."],
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }
}
