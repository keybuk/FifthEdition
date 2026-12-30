//
//  ResourcePool+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/30/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ResourcePoolCodableTests {
    @Test
    func `Pool of dice`() throws {
        try testCodable(
            json: """
            {
                "name": "Grit Dice",
                "recharge": "restShort",
                "type": "dicePool",
                "count": "1 + <$level$>",
                "number": 1,
                "faces": 6
            }
            """,
            value: ResourcePool(
                "Grit Dice",
                type: .dice(number: .fixed(1), faces: .fixed(6)),
                count: .formula("1 + <$level$>"),
                recharge: .shortRest,
            ),
        )
    }

    @Test
    func `Pool of points`() throws {
        try testCodable(
            json: """
            {
                "name": "Psi Points",
                "type": "pointPool",
                "count": 4
            }
            """,
            value: ResourcePool("Psi Points", type: .points, count: .fixed(4)),
        )
    }

    @Test
    func `Unknown type throws`() {
        let json = """
        {
            "name": "Psi Points",
            "type": "swimmingPool",
            "count": 4
        }
        """
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ResourcePool.self, from: Data(json.utf8))
        }
    }

    @Test
    func `Pool of dice without faces throws`() {
        let json = """
        {
            "name": "Grit Dice",
            "type": "dicePool",
            "count": 4,
            "number": 1
        }
        """
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ResourcePool.self, from: Data(json.utf8))
        }
    }
}
