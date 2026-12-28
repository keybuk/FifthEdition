//
//  HoardValuables+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct HoardValuablesCodableTests {
    @Test
    func `Valuables of one value`() throws {
        try testCodable(
            json: """
            {
                "type": 50,
                "amount": "3d6"
            }
            """,
            value: HoardValuables(amount: 3 * .d6, value: .fixed(50)),
        )
    }

    @Test
    func `Valuables with a rolled value`() throws {
        try testCodable(
            json: """
            {
                "typeTable": [
                    {
                        "min": 1,
                        "max": 99,
                        "type": 10
                    },
                    {
                        "min": 100,
                        "max": 100,
                        "type": 50
                    }
                ],
                "amount": "2d8"
            }
            """,
            value: HoardValuables(
                amount: 2 * .d8,
                value: .rolled([.init(rolls: 1...99, value: 10), .init(rolls: 100...100, value: 50)]),
            ),
        )
    }
}
