//
//  KeyedEncodingContainer+ChallengeRatingsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct KeyedEncodingContainerChallengeRatingsTests {
    /// Returns individual treasure for a range of challenge ratings.
    /// - Parameter challengeRatings: Range of challenge ratings.
    /// - Returns: Individual treasure with no rows.
    static func treasure(challengeRatings: ClosedRange<ChallengeRating>) -> IndividualTreasure {
        IndividualTreasure(name: "Challenge", source: "DMG", challengeRatings: challengeRatings, rows: [])
    }

    @Test
    func `Challenge ratings are encoded as whole numbers`() throws {
        let data = try JSONEncoder().encode(Self.treasure(challengeRatings: 17...30))
        let object = try #require(JSONSerialization.jsonObject(with: data) as? [String: Any])
        #expect(object["crMin"] as? Int == 17)
        #expect(object["crMax"] as? Int == 30)
    }

    @Test(arguments: [
        ChallengeRating.cr(1 / 8)...ChallengeRating.cr(1 / 4),
        ChallengeRating.cr(0)...ChallengeRating.cr(1 / 2),
        ChallengeRating.cr(0)...ChallengeRating.special("Varies"),
    ])
    func `Challenge ratings that aren't whole numbers can't be encoded`(
        challengeRatings: ClosedRange<ChallengeRating>,
    ) {
        #expect(throws: EncodingError.self) {
            try JSONEncoder().encode(Self.treasure(challengeRatings: challengeRatings))
        }
    }
}
