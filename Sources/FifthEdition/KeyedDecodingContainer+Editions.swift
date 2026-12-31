//
//  KeyedDecodingContainer+Editions.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

extension KeyedDecodingContainer {
    /// Decodes an array of content, giving each the edition of its source unless it has one.
    /// - Parameters:
    ///   - type: Type of the content.
    ///   - key: Key of the array.
    ///   - editions: Edition of each source.
    /// - Returns: The content in order.
    /// - Throws: `DecodingError` when the key is absent, or the data is not valid.
    func decodeContents<Content: CodableContent>(
        _: Content.Type,
        forKey key: Key,
        editions: SourceEditions,
    ) throws -> [Content] {
        try decode([Content].self, forKey: key).map { $0.inferringEdition(from: editions) }
    }

    /// Decodes an array of content that may be absent, giving each the edition of its source unless it has one.
    /// - Parameters:
    ///   - type: Type of the content.
    ///   - key: Key of the array.
    ///   - editions: Edition of each source.
    /// - Returns: The content in order, or an empty array when the key is absent.
    /// - Throws: `DecodingError` when the data is not valid.
    func decodeContentsIfPresent<Content: CodableContent>(
        _: Content.Type,
        forKey key: Key,
        editions: SourceEditions,
    ) throws -> [Content] {
        try contains(key) ? decodeContents(Content.self, forKey: key, editions: editions) : []
    }
}
