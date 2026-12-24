//
//  Item+ContentsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemContentsCodableTests {
    @Test
    func `Contents and related items`() throws {
        try testCodable(
            json: """
            {
                "name": "Quiver of Doom",
                "source": "HB",
                "packContents": [
                    "arrow|phb"
                ],
                "atomicPackContents": true,
                "containerCapacity": {
                    "weight": [
                        6
                    ]
                },
                "light": [
                    {
                        "bright": 10,
                        "dim": 20
                    },
                    {
                        "bright": 60,
                        "dim": 120,
                        "shape": "cone"
                    }
                ],
                "barDimensions": {
                    "l": 5,
                    "w": 2,
                    "h": 0.75
                },
                "items": [
                    "quiver|phb"
                ],
                "itemsHidden": true,
                "seeAlsoDeck": [
                    "deck of doom|hb"
                ],
                "seeAlsoVehicle": [
                    "doomship|hb"
                ]
            }
            """,
            value: Item(
                name: "Quiver of Doom",
                source: "HB",
                capacity: .init(weights: [6]),
                contents: [.init(.item("Arrow|PHB"))],
                isSoldWhole: true,
                items: ["Quiver|PHB"],
                hidesItems: true,
                lights: [.init(bright: 10, dim: 20), .init(bright: 60, dim: 120, shape: .cone)],
                dimensions: .init(length: 5, width: 2, thickness: 0.75),
                seeAlsoDecks: ["Deck of Doom|HB"],
                seeAlsoVehicles: ["Doomship|HB"],
            ),
        )
    }
}
