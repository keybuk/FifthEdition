//
//  KeyedDecodingContainer+ChallengeRatingsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct KeyedDecodingContainerChallengeRatingsTests {
    /// Decodes the challenge ratings of individual treasure.
    /// - Parameters:
    ///   - min: Lowest challenge rating, as it is written.
    ///   - max: Highest challenge rating, as it is written.
    /// - Returns: Range of challenge ratings.
    /// - Throws: Any error from decoding.
    static func challengeRatings(min: String, max: String) throws -> ClosedRange<ChallengeRating> {
        let json = #"{"name": "Challenge", "source": "DMG", "crMin": \#(min), "crMax": \#(max), "table": []}"#
        return try JSONDecoder().decode(IndividualTreasure.self, from: Data(json.utf8)).challengeRatings
    }

    @Test(arguments: [
        ("0", "4", 0...4),
        ("5", "5", 5...5),
        ("17", "30", 17...30),
    ] as [(String, String, ClosedRange<ChallengeRating>)])
    func `Challenge ratings are decoded from whole numbers`(
        min: String,
        max: String,
        challengeRatings: ClosedRange<ChallengeRating>,
    ) throws {
        #expect(try Self.challengeRatings(min: min, max: max) == challengeRatings)
    }

    @Test(arguments: [("5", "4"), ("0.125", "4"), (#""1/8""#, "4")])
    func `Challenge ratings out of order or not whole numbers throw`(min: String, max: String) {
        #expect(throws: DecodingError.self) {
            try Self.challengeRatings(min: min, max: max)
        }
    }
}
