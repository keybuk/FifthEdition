//
//  EffectRangeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EffectRangeCodableTests {
    @Test
    func `Special range`() throws {
        try testCodable(
            json: """
            {
                "type": "special"
            }
            """,
            value: EffectRange(.special),
        )
    }

    @Test
    func `Range with a distance`() throws {
        try testCodable(
            json: """
            {
                "type": "cone",
                "distance": {
                    "type": "feet",
                    "amount": 15
                }
            }
            """,
            value: EffectRange(.cone, distance: .feet(15)),
        )
    }
}
