//
//  KeyedEncodingContainer+Rolls.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension KeyedEncodingContainer {
    /// Encodes the rolls that match a row of a table to the keys of the lowest and highest.
    ///
    /// A roll of 100 is encoded as zero, for the "00" of percentile dice.
    ///
    /// - Parameters:
    ///   - rolls: Rolls that match the row.
    ///   - lowerKey: Key of the lowest roll.
    ///   - upperKey: Key of the highest roll.
    /// - Throws: `EncodingError` when a roll can't be encoded.
    mutating func encodeRolls(_ rolls: ClosedRange<Int>, from lowerKey: Key, to upperKey: Key) throws {
        try encode(rolls.lowerBound == 100 ? 0 : rolls.lowerBound, forKey: lowerKey)
        try encode(rolls.upperBound == 100 ? 0 : rolls.upperBound, forKey: upperKey)
    }
}
