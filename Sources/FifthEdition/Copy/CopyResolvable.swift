//
//  CopyResolvable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Content that a container can decode as a copy of other content.
///
/// A container decodes an array of these with ``decodeCopies(_:forKey:configuration:)``, which finds the parent and
/// templates of each copy, and has the content decode itself from them.
protocol CopyResolvable: CopyableContent, Decodable, PublishedContent, Sendable {
    /// Decodes a copy of other content.
    /// - Parameters:
    ///   - decoder: Decoder for the content.
    ///   - parent: Content that the copy starts from.
    ///   - templates: Templates by identity, which include every one that the copy applies.
    /// - Throws: `DecodingError` when the data is not valid, or a change can't be made.
    init(from decoder: any Decoder, copying parent: Self, templates: [UID: Template]) throws

    /// Decodes only the identifier of the content.
    /// - Parameter decoder: Decoder to read data from.
    /// - Returns: The identifier.
    /// - Throws: `DecodingError` when the name or the source is missing.
    static func decodeUID(from decoder: any Decoder) throws -> UID
}

extension CopyResolvable {
    /// Decodes only the identifier of the content.
    /// - Parameter decoder: Decoder to read data from.
    /// - Returns: The identifier.
    /// - Throws: `DecodingError` when the name or the source is missing.
    static func decodeUID(from decoder: any Decoder) throws -> UID {
        // {"name": "Dagger of Doom", "source": "HB"}
        let container = try decoder.container(keyedBy: DynamicCodingKey.self)
        return try UID(
            container.decode(String.self, forKey: DynamicCodingKey("name")),
            source: container.decode(String.self, forKey: DynamicCodingKey("source")),
        )
    }
}
