//
//  TrapsAndHazardsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct TrapsAndHazardsCodableTests {
    @Test
    func `Traps and hazards with traps and hazards`() throws {
        try testCodable(
            json: """
            {
                "trap": [
                    {
                        "name": "Net",
                        "source": "DMG",
                        "trapHazType": "MECH",
                        "entries": []
                    }
                ],
                "hazard": [
                    {
                        "name": "Lava",
                        "source": "HB",
                        "entries": []
                    }
                ]
            }
            """,
            value: TrapsAndHazards(
                traps: [Trap(name: "Net", source: "DMG", type: .mechanical)],
                hazards: [Hazard(name: "Lava", source: "HB")],
            ),
        )
    }
}
