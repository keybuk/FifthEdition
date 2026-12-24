//
//  KeyedDecodingContainer+Changes.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension KeyedDecodingContainer {
    /// Decodes the changes to one property, which may be a single change.
    /// - Parameter key: Key of the property.
    /// - Returns: The changes, or an empty array when the key is absent.
    /// - Throws: `DecodingError` when a change is not valid.
    func decodeChanges<Change: Decodable>(forKey key: Key) throws -> [Change] {
        if !contains(key) {
            []
        } else if (try? nestedUnkeyedContainer(forKey: key)) != nil {
            try decode([Change].self, forKey: key)
        } else {
            try [decode(Change.self, forKey: key)]
        }
    }

    /// Decodes the changes to one set property, whose items decode with a configuration, which may be a single change.
    /// - Parameters:
    ///   - key: Key of the property.
    ///   - configuration: Configuration to decode the items with.
    /// - Returns: The changes, or an empty array when the key is absent.
    /// - Throws: `DecodingError` when a change is not valid.
    func decodeChanges<Element: DecodableWithConfiguration>(
        forKey key: Key,
        configuration: Element.DecodingConfiguration,
    ) throws -> [SetChange<Element>] {
        if !contains(key) {
            []
        } else if (try? nestedUnkeyedContainer(forKey: key)) != nil {
            try decode([SetChange<Element>].self, forKey: key, configuration: configuration)
        } else {
            try [decode(SetChange<Element>.self, forKey: key, configuration: configuration)]
        }
    }
}
