//
//  KeyedDecodingContainer+ChallengeRatings.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension KeyedDecodingContainer {
    /// Decodes a range of challenge ratings from the keys of the lowest and highest.
    /// - Parameters:
    ///   - lowerKey: Key of the lowest challenge rating.
    ///   - upperKey: Key of the highest challenge rating.
    /// - Returns: Range of challenge ratings.
    /// - Throws: `DecodingError` when either is missing or isn't a whole number, or they are out of order.
    func decodeChallengeRatings(from lowerKey: Key, to upperKey: Key) throws -> ClosedRange<ChallengeRating> {
        // {"crMin": 0, "crMax": 4}
        let range = try decodeRange(from: lowerKey, to: upperKey)
        return ChallengeRating.cr(Double(range.lowerBound))...ChallengeRating.cr(Double(range.upperBound))
    }
}
