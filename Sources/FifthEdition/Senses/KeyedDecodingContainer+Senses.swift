//
//  KeyedDecodingContainer+Senses.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension KeyedDecodingContainer {
    /// Decodes the ranges of the senses that a character gains, if present.
    /// - Parameter key: The key that the decoded value is associated with.
    /// - Returns: Range in feet of each sense, or an empty dictionary when the key is absent.
    /// - Throws: `DecodingError` when a sense isn't known, or two sets of senses hold the same one.
    func decodeSensesIfPresent(forKey key: Key) throws -> [Sense: Int] {
        // [{"blindsight": 10}]
        let senses = try decodeIfPresent([[String: Int]].self, forKey: key) ?? []
        return try senses.joined().reduce(into: [:]) { ranges, range in
            guard let sense = Sense(option: range.key), ranges[sense] == nil else {
                throw DecodingError.dataCorruptedError(
                    forKey: key,
                    in: self,
                    debugDescription: "Unknown or repeated sense: \(range.key)",
                )
            }
            ranges[sense] = range.value
        }
    }
}
