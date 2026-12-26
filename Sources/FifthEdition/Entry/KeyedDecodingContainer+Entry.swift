//
//  KeyedDecodingContainer+Entry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

extension KeyedDecodingContainer {
    /// Decodes an entry from within an object of its own, if there is one.
    /// - Parameter key: Key of the object.
    /// - Returns: The entry, or `nil` when there is no object.
    /// - Throws: `DecodingError` when the object has no entry, or the entry isn't valid.
    func decodeNestedEntryIfPresent(forKey key: Key) throws -> Entry? {
        // {"entry": "Survival and eventual revenge"}
        guard contains(key) else { return nil }
        return try nestedContainer(keyedBy: Entry.CodingKeys.self, forKey: key).decode(Entry.self, forKey: .entry)
    }
}
