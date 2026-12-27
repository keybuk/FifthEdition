//
//  KeyedEncodingContainer+Entry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

extension KeyedEncodingContainer {
    /// Encodes an image as an entry, unless there is none.
    /// - Parameters:
    ///   - image: The image.
    ///   - key: Key of the entry.
    /// - Throws: `EncodingError` when the image can't be encoded.
    mutating func encodeImageIfPresent(_ image: Entry.Image?, forKey key: Key) throws {
        if let image {
            try encode(Entry.image(image), forKey: key)
        }
    }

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
