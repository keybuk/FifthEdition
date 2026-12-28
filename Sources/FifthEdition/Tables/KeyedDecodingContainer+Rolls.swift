//
//  KeyedDecodingContainer+Rolls.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension KeyedDecodingContainer {
    /// Decodes a range from the keys of its bounds.
    /// - Parameters:
    ///   - lowerKey: Key of the lower bound.
    ///   - upperKey: Key of the upper bound.
    /// - Returns: Range of the values.
    /// - Throws: `DecodingError` when a bound is missing, or the bounds are out of order.
    func decodeRange(from lowerKey: Key, to upperKey: Key) throws -> ClosedRange<Int> {
        try range(from: decode(Int.self, forKey: lowerKey), to: decode(Int.self, forKey: upperKey), upperKey: upperKey)
    }

    /// Decodes the rolls that match a row of a table from the keys of the lowest and highest.
    ///
    /// A highest roll of zero is the "00" of percentile dice, which is a roll of 100.
    ///
    /// - Parameters:
    ///   - lowerKey: Key of the lowest roll.
    ///   - upperKey: Key of the highest roll.
    /// - Returns: Rolls that match the row.
    /// - Throws: `DecodingError` when a roll is missing, or the rolls are out of order.
    func decodeRolls(from lowerKey: Key, to upperKey: Key) throws -> ClosedRange<Int> {
        let lowest = try decode(Int.self, forKey: lowerKey)
        let highest = try decode(Int.self, forKey: upperKey)

        // {"min": 0, "max": 0} is a roll of 100 alone, and {"min": 97, "max": 0} is 97 to 100.
        return if highest == 0 {
            try range(from: lowest == 0 ? 100 : lowest, to: 100, upperKey: upperKey)
        } else {
            try range(from: lowest, to: highest, upperKey: upperKey)
        }
    }

    /// Returns a range of decoded values.
    /// - Parameters:
    ///   - lower: Lower bound.
    ///   - upper: Upper bound.
    ///   - upperKey: Key of the upper bound.
    /// - Returns: Range of the values.
    /// - Throws: `DecodingError` when the bounds are out of order.
    private func range(from lower: Int, to upper: Int, upperKey: Key) throws -> ClosedRange<Int> {
        guard lower <= upper else {
            throw DecodingError.dataCorruptedError(
                forKey: upperKey,
                in: self,
                debugDescription: "Range is out of order: \(lower) to \(upper)",
            )
        }

        return lower...upper
    }
}
