//
//  KeyedDecodingContainer+Nil.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension KeyedDecodingContainer {
    /// Decodes a null value for the given key, if present.
    ///
    /// Decoding with a configuration fails on `null`, unlike plain `decodeIfPresent`, so a key that a copy or version
    /// may clear with `null` checks for it first.
    ///
    /// - Parameter key: The key that the decoded value is associated with.
    /// - Returns: `true` when the key is present and its value is `null`, and `false` otherwise.
    /// - Throws: `DecodingError` when the container cannot be read.
    func decodeNilIfPresent(forKey key: Key) throws -> Bool {
        try contains(key) && decodeNil(forKey: key)
    }
}
