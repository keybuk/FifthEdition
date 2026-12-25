//
//  KeyedDecodingContainer+UID.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension KeyedDecodingContainer {
    /// Decodes an identifier of content.
    /// - Parameters:
    ///   - key: Key of the identifier.
    ///   - defaultSource: Source of the content when the identifier names none.
    /// - Returns: The identifier.
    /// - Throws: `DecodingError` when the value isn't a string.
    func decodeUID(forKey key: Key, defaultSource: String) throws -> UID {
        // "longsword|xphb", or "longsword"
        let string = try decode(String.self, forKey: key)
        return UID(string: string) ?? UID(string, source: defaultSource)
    }

    /// Decodes an identifier of content, if there is one.
    /// - Parameters:
    ///   - key: Key of the identifier.
    ///   - defaultSource: Source of the content when the identifier names none.
    /// - Returns: The identifier, or `nil` when there is none.
    /// - Throws: `DecodingError` when the value isn't a string.
    func decodeUIDIfPresent(forKey key: Key, defaultSource: String) throws -> UID? {
        // "longsword|xphb", or "longsword"
        guard let string = try decodeIfPresent(String.self, forKey: key) else { return nil }
        return UID(string: string) ?? UID(string, source: defaultSource)
    }

    /// Decodes the identifiers of a list of content.
    /// - Parameters:
    ///   - key: Key of the identifiers.
    ///   - defaultSource: Source of the content when an identifier names none.
    /// - Returns: The identifiers, which are empty when there are none.
    /// - Throws: `DecodingError` when the value isn't an array of strings.
    func decodeUIDsIfPresent(forKey key: Key, defaultSource: String) throws -> [UID] {
        // ["longsword|xphb", "longsword"]
        let strings = try decodeIfPresent([String].self, forKey: key) ?? []
        return strings.map { UID(string: $0) ?? UID($0, source: defaultSource) }
    }
}
