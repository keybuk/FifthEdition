//
//  BastionFacilitiesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct BastionFacilitiesCodableTests {
    @Test
    func `Facilities with facilities and fluff`() throws {
        try testCodable(
            json: """
            {
                "facility": [
                    {
                        "name": "Bedroom",
                        "source": "XDMG",
                        "facilityType": "basic",
                        "entries": [
                            "Somewhere to sleep."
                        ]
                    }
                ],
                "facilityFluff": [
                    {
                        "name": "Bedroom",
                        "source": "XDMG",
                        "entries": [
                            "Do not disturb."
                        ]
                    }
                ]
            }
            """,
            value: BastionFacilities(
                facilities: [
                    BastionFacility(name: "Bedroom", source: "XDMG", type: .basic, entries: ["Somewhere to sleep."]),
                ],
                fluff: [Fluff(name: "Bedroom", source: "XDMG", entries: ["Do not disturb."])],
            ),
        )
    }
}
