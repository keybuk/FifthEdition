//
//  Hazard+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct HazardCodableTests {
    @Test
    func `Hazard with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Lava",
                "source": "HB",
                "entries": [
                    "It is hot."
                ]
            }
            """,
            value: Hazard(name: "Lava", source: "HB", entries: ["It is hot."]),
        )
    }

    @Test
    func `Hazard with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Extreme Cold",
                "alias": [
                    "Chill"
                ],
                "trapHazType": "ENV",
                "source": "DMG",
                "page": 110,
                "otherSources": [
                    {
                        "source": "HB"
                    }
                ],
                "reprintedAs": [
                    "Extreme Cold|XDMG"
                ],
                "entries": [
                    "It is cold."
                ],
                "legacy": true,
                "rating": [
                    {
                        "tier": 1,
                        "threat": "deadly"
                    }
                ],
                "hasFluff": true,
                "hasFluffImages": true,
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true
            }
            """,
            value: Hazard(
                name: "Extreme Cold",
                alias: ["Chill"],
                source: "DMG",
                page: 110,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                isLegacy: true,
                otherSources: [Citation("HB")],
                reprintedAs: ["Extreme Cold|XDMG"],
                type: .environmental,
                ratings: [.init(.deadly, levels: 1...4)],
                entries: ["It is cold."],
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }
}
