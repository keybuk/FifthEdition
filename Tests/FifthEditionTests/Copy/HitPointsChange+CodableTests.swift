//
//  HitPointsChange+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct HitPointsChangeCodableTests {
    @Test
    func `Codes multiplying the average`() throws {
        try testCodable(json: """
        {"mode": "scalarMultProp", "prop": "average", "scalar": 0.5, "floor": true}
        """, value: HitPointsChange.multiplyAverage(by: 0.5, roundingDown: true))
    }

    @Test
    func `Codes wrapping the formula`() throws {
        try testCodable(json: """
        {"mode": "prefixSuffixStringProp", "prop": "formula", "prefix": "floor((", "suffix": ") ÷ 2)"}
        """, value: HitPointsChange.wrapFormula(prefix: "floor((", suffix: ") ÷ 2)"))
    }

    @Test
    func `Codes removing the hit points`() throws {
        try testCodable(json: #""remove""#, value: HitPointsChange.removeAll)
    }

    @Test
    func `Unknown property throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(HitPointsChange.self, from: Data("""
            {"mode": "scalarMultProp", "prop": "formula", "scalar": 0.5}
            """.utf8))
        }
    }
}
