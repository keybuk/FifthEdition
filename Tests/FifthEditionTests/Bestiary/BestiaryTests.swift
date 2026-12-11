//
//  BestiaryTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/3/26.
//

@testable import FifthEdition
import Testing

struct BestiaryCodableTests {
    @Test
    func `Bestiary encodes meta block`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "dependencies": {
                        "monster": [
                            "MM",
                            "VRGR"
                        ]
                    },
                    "otherSources": {
                        "monster": {
                            "MM": "CoS",
                            "VRGR": "CoS"
                        }
                    }
                }
            }
            """,
            value: Bestiary(
                meta: Meta(dependencies: [.monster: ["MM", "VRGR"]],
                           otherSources: [.monster: ["MM": "CoS", "VRGR": "CoS"]]),
            ),
        )
    }
}
