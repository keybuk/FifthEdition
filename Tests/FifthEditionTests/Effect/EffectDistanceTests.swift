//
//  EffectDistanceTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EffectDistanceCodableTests {
    @Test(arguments: [
        ("feet", EffectDistance.feet(10)),
        ("yards", .yards(10)),
        ("miles", .miles(10)),
    ])
    func `Measured distance`(type: String, distance: EffectDistance) throws {
        try testCodable(
            json: """
            {
                "type": "\(type)",
                "amount": 10
            }
            """,
            value: distance,
        )
    }

    @Test(arguments: [
        ("self", EffectDistance.caster),
        ("touch", .touch),
        ("sight", .sight),
        ("plane", .plane),
        ("unlimited", .unlimited),
    ])
    func `Distance without an amount`(type: String, distance: EffectDistance) throws {
        try testCodable(
            json: """
            {
                "type": "\(type)"
            }
            """,
            value: distance,
        )
    }

    @Test
    func `Measured distance without an amount`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(EffectDistance.self, from: Data("""
            {
                "type": "feet"
            }
            """.utf8))
        }
    }
}
