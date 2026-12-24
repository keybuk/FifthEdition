//
//  Item+CostTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ItemCostCodableTests {
    @Test
    func `Cost in copper pieces`() throws {
        try testCodable(
            json: """
            {
                "name": "Sling Bullet",
                "source": "PHB",
                "value": 0.2
            }
            """,
            value: Item(name: "Sling Bullet", source: "PHB", cost: .copper(0.2)),
        )
    }

    @Test
    func `Cost as a multiple`() throws {
        try testCodable(
            json: """
            {
                "name": "Barding",
                "source": "PHB",
                "valueMult": 4
            }
            """,
            value: Item(name: "Barding", source: "PHB", cost: .multiple(4)),
        )
    }

    @Test
    func `Cost of a rarity`() throws {
        try testCodable(
            json: """
            {
                "name": "Laser Rifle",
                "source": "DMG",
                "valueRarity": "very rare"
            }
            """,
            value: Item(name: "Laser Rifle", source: "DMG", costRarity: .veryRare),
        )
    }

    @Test
    func `No cost`() throws {
        let json = """
        {
            "name": "Alchemist's Doom",
            "source": "SCC",
            "value": null
        }
        """

        #expect(try JSONDecoder().decode(Item.self, from: Data(json.utf8)).cost == nil)
    }
}
