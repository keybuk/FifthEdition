//
//  KeyedDecodingContainer+StatEntry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension KeyedDecodingContainer {
    /// Decodes the text that is printed in place of a stat of a species, if present.
    /// - Parameter key: The key that the decoded value is associated with.
    /// - Returns: The text, without the title of the stat, or `nil` when the key is absent.
    /// - Throws: `DecodingError` when the value isn't an item with one entry.
    func decodeStatEntryIfPresent(forKey key: Key) throws -> Entry? {
        guard let entry = try decodeIfPresent(Entry.self, forKey: key) else { return nil }

        // {"type": "item", "name": "Size:", "entries": ["Medium (about 5-7 feet tall)"]}
        if case let .item(item) = entry {
            switch (item.entry, item.entries.first, item.entries.count) {
            case let (text?, nil, _), let (nil, text?, 1): return text
            default: break
            }
        }
        throw DecodingError.dataCorruptedError(
            forKey: key,
            in: self,
            debugDescription: "Stat is not an item with one entry",
        )
    }
}
