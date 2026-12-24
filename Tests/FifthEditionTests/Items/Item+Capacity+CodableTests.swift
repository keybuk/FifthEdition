//
//  Item+Capacity+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ItemCapacityCodableTests {
    @Test
    func `Weightless compartments`() throws {
        try testCodable(
            json: """
            {
                "weight": [
                    20,
                    20,
                    80
                ],
                "weightless": true
            }
            """,
            value: Item.Capacity(isWeightless: true, weights: [20, 20, 80]),
        )
    }

    @Test
    func `Volume`() throws {
        try testCodable(
            json: """
            {
                "volume": [
                    0.5
                ]
            }
            """,
            value: Item.Capacity(volumes: [0.5]),
        )
    }

    @Test
    func `Items`() throws {
        try testCodable(
            json: """
            {
                "item": [
                    {
                        "arrow|phb": 60,
                        "crossbow bolt|phb": 60
                    },
                    {
                        "javelin|phb": 18
                    }
                ]
            }
            """,
            value: Item.Capacity(items: [["Arrow|PHB": 60, "Crossbow Bolt|PHB": 60], ["Javelin|PHB": 18]]),
        )
    }

    @Test
    func `Item without a source`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Item.Capacity.self, from: Data(#"{"item": [{"arrow": 60}]}"#.utf8))
        }
    }
}
