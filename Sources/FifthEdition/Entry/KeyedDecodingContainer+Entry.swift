//
//  KeyedDecodingContainer+Entry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

extension KeyedDecodingContainer {
    /// Decodes an image that is written as an entry, if there is one.
    /// - Parameter key: Key of the entry.
    /// - Returns: The image, or `nil` when there is none.
    /// - Throws: `DecodingError` when the entry isn't valid, or is not an image.
    func decodeImageIfPresent(forKey key: Key) throws -> Entry.Image? {
        // {"type": "image", "href": {...}}
        guard let entry = try decodeIfPresent(Entry.self, forKey: key) else { return nil }
        guard case let .image(image) = entry else {
            throw DecodingError.dataCorruptedError(forKey: key, in: self, debugDescription: "Entry is not an image")
        }
        return image
    }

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
