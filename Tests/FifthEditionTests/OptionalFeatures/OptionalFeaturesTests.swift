//
//  OptionalFeaturesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct OptionalFeaturesCodableTests {
    @Test
    func `Optional features with features`() throws {
        try testCodable(
            json: """
            {
                "optionalfeature": [
                    {
                        "name": "Careful Spell",
                        "source": "XPHB",
                        "featureType": [
                            "MM"
                        ],
                        "entries": [
                            "Protect creatures."
                        ]
                    }
                ]
            }
            """,
            value: [
                OptionalFeature(
                    name: "Careful Spell",
                    source: "XPHB",
                    types: [.metamagic],
                    entries: ["Protect creatures."],
                ),
            ] as OptionalFeatures,
        )
    }
}
