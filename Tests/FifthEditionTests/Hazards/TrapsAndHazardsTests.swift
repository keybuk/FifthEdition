//
//  TrapsAndHazardsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct TrapsAndHazardsCodableTests {
    @Test
    func `Traps and hazards with traps, hazards, and fluff`() throws {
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
                ],
                "trapFluff": [
                    {
                        "name": "Net",
                        "source": "DMG",
                        "entries": [
                            "You walked right into it."
                        ]
                    }
                ],
                "hazardFluff": [
                    {
                        "name": "Lava",
                        "source": "HB",
                        "entries": [
                            "The floor is this."
                        ]
                    }
                ]
            }
            """,
            value: TrapsAndHazards(
                traps: [Trap(name: "Net", source: "DMG", type: .mechanical)],
                hazards: [Hazard(name: "Lava", source: "HB")],
                trapFluff: [Fluff(name: "Net", source: "DMG", entries: ["You walked right into it."])],
                hazardFluff: [Fluff(name: "Lava", source: "HB", entries: ["The floor is this."])],
            ),
        )
    }

    @Test
    func `Collections that the file doesn't have are empty`() throws {
        let trapsAndHazards = try JSONDecoder().decode(
            TrapsAndHazards.self,
            from: Data(#"{"hazardFluff": [{"name": "Lava", "source": "HB"}]}"#.utf8),
            configuration: [:],
        )
        #expect(trapsAndHazards == TrapsAndHazards(hazardFluff: [Fluff(name: "Lava", source: "HB")]))
    }

    @Test
    func `Copies of fluff that are missing are listed by kind`() {
        #expect(throws: UnresolvedCopiesError([.trapFluff: ["Net|DMG"], .hazardFluff: ["Lava|HB"]])) {
            try JSONDecoder().decode(TrapsAndHazards.self, from: Data("""
            {
                "trapFluff": [
                    {"name": "Falling Net", "source": "XDMG", "_copy": {"name": "Net", "source": "DMG"}}
                ],
                "hazardFluff": [
                    {"name": "Magma", "source": "HB", "_copy": {"name": "Lava", "source": "HB"}}
                ]
            }
            """.utf8), configuration: [:])
        }
    }
}
