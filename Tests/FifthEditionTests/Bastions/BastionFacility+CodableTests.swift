//
//  BastionFacility+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct BastionFacilityCodableTests {
    @Test
    func `Facility with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Bedroom",
                "source": "XDMG",
                "facilityType": "basic",
                "entries": [
                    "Somewhere to sleep."
                ]
            }
            """,
            value: BastionFacility(name: "Bedroom", source: "XDMG", type: .basic, entries: ["Somewhere to sleep."]),
        )
    }

    @Test
    func `Facility that is a copy`() throws {
        try testCodable(
            json: """
            {
                "name": "Greenhouse",
                "source": "HB",
                "facilityType": "special",
                "entries": [
                    "Somewhere to grow."
                ],
                "_copyOf": {
                    "name": "Garden",
                    "source": "XDMG"
                }
            }
            """,
            value: BastionFacility(
                name: "Greenhouse",
                source: "HB",
                copyOf: "Garden|XDMG",
                type: .special,
                entries: ["Somewhere to grow."],
            ),
        )
    }

    @Test
    func `Facility with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Reliquary",
                "alias": [
                    "Shrine"
                ],
                "source": "XDMG",
                "otherSources": [
                    {
                        "source": "HB",
                        "page": 7
                    }
                ],
                "referenceSources": [
                    "FRHoF"
                ],
                "page": 346,
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true,
                "reprintedAs": [
                    "Reliquary|HB"
                ],
                "facilityType": "special",
                "level": 13,
                "prerequisite": [
                    {
                        "spellcastingFocus": [
                            "druid"
                        ]
                    }
                ],
                "space": [
                    "cramped"
                ],
                "hirelings": [
                    {
                        "exact": 1
                    }
                ],
                "orders": [
                    "harvest"
                ],
                "entries": [
                    "This vault holds sacred objects."
                ],
                "hasFluff": true,
                "hasFluffImages": true
            }
            """,
            value: BastionFacility(
                name: "Reliquary",
                alias: ["Shrine"],
                source: "XDMG",
                page: 346,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                otherSources: [Citation("HB", page: 7)],
                referenceSources: ["FRHoF"],
                reprintedAs: ["Reliquary|HB"],
                type: .special,
                level: 13,
                prerequisites: [Prerequisite(spellcastingFocuses: [.druidic])],
                spaces: [.cramped],
                hirelings: [.init(.exact(1))],
                orders: [.harvest],
                entries: ["This vault holds sacred objects."],
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }

    @Test
    func `Facility with a type and order used by homebrew`() throws {
        try testCodable(
            json: """
            {
                "name": "Web",
                "source": "HB",
                "facilityType": "mobile",
                "orders": [
                    "spideySense"
                ],
                "entries": []
            }
            """,
            value: BastionFacility(
                name: "Web",
                source: "HB",
                type: .init(rawValue: "mobile"),
                orders: [.init(rawValue: "spideySense")],
            ),
        )
    }
}
