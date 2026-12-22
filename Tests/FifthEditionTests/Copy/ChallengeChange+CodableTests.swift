//
//  ChallengeChange+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ChallengeChangeCodableTests {
    @Test
    func `Codes multiplying experience points`() throws {
        try testCodable(json: """
        {"mode": "scalarMultXp", "scalar": 0.5, "floor": true}
        """, value: ChallengeChange.multiplyExperiencePoints(by: 0.5, roundingDown: true))
        try testCodable(json: """
        {"mode": "scalarMultXp", "scalar": 2}
        """, value: ChallengeChange.multiplyExperiencePoints(by: 2))
    }

    @Test
    func `Unknown mode throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ChallengeChange.self, from: Data("""
            {"mode": "scalarAddXp", "scalar": 1000}
            """.utf8))
        }
    }
}
