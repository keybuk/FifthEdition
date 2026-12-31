//
//  Card+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

extension Card: CopyableContent {
    /// Property that a copy of a card takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = PrintingProperty
}

extension Card: CopyDecodable {
    /// Decodes only the identifier of the content, with the set of its parent when a copy leaves it out.
    /// - Parameter decoder: Decoder to read data from.
    /// - Returns: The identifier.
    /// - Throws: `DecodingError` when the name, the source, or the set is missing.
    static func decodeIdentifier(from decoder: any Decoder) throws -> Identifier {
        // {"name": "Sun", "set": "Deck of Many Things", "source": "DMG"}, or
        // {"name": "Sun", "source": "HB", "_copy": {"name": "Sun", "set": "Deck of Many Things", "source": "DMG"}}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let copy = try container.decodeIfPresent(Copy<Self>.self, forKey: .copy)
        return try Identifier(
            container.decode(String.self, forKey: .name),
            set: container.decodeIfPresent(String.self, forKey: .set)
                ?? copy?.identifier.set
                ?? container.decode(String.self, forKey: .set),
            source: container.decode(String.self, forKey: .source),
        )
    }

    /// Makes the changes to one property.
    /// - Parameters:
    ///   - key: Key of the property.
    ///   - container: Container that holds the changes, under the key of the property that each is for.
    /// - Throws: `DecodingError` when the changes aren't valid or the property has none, and ``CopyError`` when a
    ///   change can't be made.
    mutating func change(_ key: CodingKeys, from container: KeyedDecodingContainer<CodingKeys>) throws {
        switch key {
        case .entries:
            let changes: [ListChange<Entry>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try entries.apply(change)
            }
        default:
            throw container.unsupportedChange(forKey: key)
        }
    }

    /// Takes the value of a key that a copy leaves out from the content it copies.
    /// - Parameters:
    ///   - key: Key that the copy leaves out.
    ///   - parent: Content that the copy starts from.
    mutating func inherit(_ key: CodingKeys, from parent: Self) {
        switch key {
        case .name, .source, .copy, .copyOf, .edition: break
        case .alias: alias = parent.alias
        case .otherSources: otherSources = parent.otherSources
        case .referenceSources: referenceSources = parent.referenceSources
        case .reprintedAs: reprintedAs = parent.reprintedAs
        case .set: set = parent.set
        case .page: page = parent.page
        case .srd: srd = parent.srd
        case .srd52: srd52 = parent.srd52
        case .basicRules: basicRules = parent.basicRules
        case .basicRules2024: basicRules2024 = parent.basicRules2024
        case .entries: entries = parent.entries
        case .face: face = parent.face
        case .back: back = parent.back
        case .suit: suit = parent.suit
        case .value:
            // The copy may have named the value itself.
            if let number = parent.value?.number {
                value = Value(number, name: value?.name)
            }
        case .valueName: value?.name = parent.value?.name
        }
    }
}
