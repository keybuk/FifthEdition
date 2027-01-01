//
//  FeatsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct FeatsCodableTests {
    @Test
    func `Feats with feats and fluff`() throws {
        try testCodable(
            json: """
            {
                "feat": [
                    {
                        "name": "Alert",
                        "source": "XPHB",
                        "entries": [
                            "You gain the following benefits."
                        ]
                    }
                ],
                "featFluff": [
                    {
                        "name": "Alert",
                        "source": "XPHB",
                        "entries": [
                            "Did you hear that?"
                        ]
                    }
                ]
            }
            """,
            value: Feats(
                [Feat(name: "Alert", source: "XPHB", entries: ["You gain the following benefits."])],
                fluff: [Fluff(name: "Alert", source: "XPHB", entries: ["Did you hear that?"])],
            ),
        )
    }
}
