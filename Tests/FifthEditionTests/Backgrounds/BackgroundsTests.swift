//
//  BackgroundsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct BackgroundsCodableTests {
    @Test
    func `Backgrounds with backgrounds and fluff`() throws {
        try testCodable(
            json: """
            {
                "background": [
                    {
                        "name": "Acolyte",
                        "source": "PHB",
                        "entries": [
                            "You served in a temple."
                        ]
                    }
                ],
                "backgroundFluff": [
                    {
                        "name": "Acolyte",
                        "source": "PHB",
                        "entries": [
                            "The gods noticed, mostly."
                        ]
                    }
                ]
            }
            """,
            value: Backgrounds(
                [Background(name: "Acolyte", source: "PHB", entries: ["You served in a temple."])],
                fluff: [Fluff(name: "Acolyte", source: "PHB", entries: ["The gods noticed, mostly."])],
            ),
        )
    }
}
