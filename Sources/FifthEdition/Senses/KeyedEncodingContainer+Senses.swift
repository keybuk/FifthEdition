//
//  KeyedEncodingContainer+Senses.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension KeyedEncodingContainer {
    /// Encodes the ranges of the senses that a character gains, if there are any.
    /// - Parameters:
    ///   - senses: Range in feet of each sense.
    ///   - key: The key to associate the value with.
    /// - Throws: `EncodingError` when the value is invalid in the current context for this format.
    mutating func encodeSensesIfPresent(_ senses: [Sense: Int], forKey key: Key) throws {
        guard !senses.isEmpty else { return }
        try encode([senses.reduce(into: [:]) { $0[$1.key.rawValue] = $1.value }], forKey: key)
    }
}
