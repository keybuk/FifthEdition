//
//  ObjectsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ObjectsCodableTests {
    @Test
    func `Objects with objects`() throws {
        try testCodable(
            json: """
            {
                "object": [
                    {
                        "name": "Barrel",
                        "source": "HB",
                        "size": [
                            "M"
                        ],
                        "objectType": "U",
                        "hp": 18
                    }
                ]
            }
            """,
            value: [Object(
                name: "Barrel",
                source: "HB",
                type: .unknown,
                size: [.medium],
                hitPoints: .fixed(18),
            )] as Objects,
        )
    }
}
