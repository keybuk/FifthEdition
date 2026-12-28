//
//  KeyedEncodingContainer+ChallengeRatings.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension KeyedEncodingContainer {
    /// Encodes a range of challenge ratings to the keys of the lowest and highest.
    /// - Parameters:
    ///   - challengeRatings: Range of challenge ratings.
    ///   - lowerKey: Key of the lowest challenge rating.
    ///   - upperKey: Key of the highest challenge rating.
    /// - Throws: `EncodingError` when either isn't a whole number.
    mutating func encodeChallengeRatings(
        _ challengeRatings: ClosedRange<ChallengeRating>,
        from lowerKey: Key,
        to upperKey: Key,
    ) throws {
        for (challengeRating, key) in [
            (challengeRatings.lowerBound, lowerKey),
            (challengeRatings.upperBound, upperKey),
        ] {
            guard case let .cr(value) = challengeRating, let number = Int(exactly: value) else {
                throw EncodingError.invalidValue(challengeRating, .init(
                    codingPath: codingPath + [key],
                    debugDescription: "Challenge rating is not a whole number",
                ))
            }

            try encode(number, forKey: key)
        }
    }
}
