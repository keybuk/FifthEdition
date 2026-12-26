//
//  KeyedEncodingContainer+Entry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

extension KeyedEncodingContainer {
    /// Encodes an entry within an object of its own, unless there is none.
    /// - Parameters:
    ///   - entry: The entry.
    ///   - key: Key of the object.
    /// - Throws: `EncodingError` when the entry can't be encoded.
    mutating func encodeNestedEntryIfPresent(_ entry: Entry?, forKey key: Key) throws {
        if let entry {
            var container = nestedContainer(keyedBy: Entry.CodingKeys.self, forKey: key)
            try container.encode(entry, forKey: .entry)
        }
    }
}
