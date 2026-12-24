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
    func `Feats with feats`() throws {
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
                ]
            }
            """,
            value: [Feat(name: "Alert", source: "XPHB", entries: ["You gain the following benefits."])] as Feats,
        )
    }
}
