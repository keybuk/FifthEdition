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
    func `Facilities with facilities`() throws {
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
                ]
            }
            """,
            value: BastionFacilities(facilities: [
                BastionFacility(name: "Bedroom", source: "XDMG", type: .basic, entries: ["Somewhere to sleep."]),
            ]),
        )
    }
}
