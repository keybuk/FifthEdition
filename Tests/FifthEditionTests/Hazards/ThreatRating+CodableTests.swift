//
//  ThreatRating+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ThreatRatingCodableTests {
    @Test
    func `Threat to a tier of play`() throws {
        try testCodable(
            json: """
            {
                "tier": 2,
                "threat": "deadly"
            }
            """,
            value: ThreatRating(.deadly, levels: 5...10),
        )
    }

    @Test
    func `Threat to a range of levels`() throws {
        try testCodable(
            json: """
            {
                "level": {
                    "min": 3,
                    "max": 5
                },
                "threat": "setback"
            }
            """,
            value: ThreatRating(.setback, levels: 3...5),
        )
    }

    @Test
    func `Threat to every level`() throws {
        try testCodable(
            json: """
            {
                "threat": "nuisance"
            }
            """,
            value: ThreatRating(.nuisance),
        )
    }

    @Test
    func `Unknown tier throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ThreatRating.self, from: Data(#"{"tier": 5, "threat": "deadly"}"#.utf8))
        }
    }
}
