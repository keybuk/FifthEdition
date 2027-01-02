//
//  KeyedEncodingContainer+StatEntry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension KeyedEncodingContainer {
    /// Encodes the text that is printed in place of a stat of a species, if present.
    /// - Parameters:
    ///   - entry: The text, without the title of the stat.
    ///   - title: Title of the stat.
    ///   - key: The key to associate the value with.
    /// - Throws: `EncodingError` when the text can't be encoded.
    mutating func encodeStatEntryIfPresent(_ entry: Entry?, title: String, forKey key: Key) throws {
        guard let entry else { return }

        // {"type": "item", "name": "Size:", "entries": ["Medium (about 5-7 feet tall)"]}
        try encode(Entry.item(.init(name: title, entries: [entry])), forKey: key)
    }
}
