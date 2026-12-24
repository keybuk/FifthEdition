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
    func `Backgrounds with backgrounds`() throws {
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
                ]
            }
            """,
            value: [Background(name: "Acolyte", source: "PHB", entries: ["You served in a temple."])] as Backgrounds,
        )
    }
}
