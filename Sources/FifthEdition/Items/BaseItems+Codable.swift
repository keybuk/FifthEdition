//
//  BaseItems+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension BaseItems {
    enum CodingKeys: String, CodingKey {
        case items = "baseitem"
        case properties = "itemProperty"
        case types = "itemType"
        case typeAdditions = "itemTypeAdditionalEntries"
        case entries = "itemEntry"
        case masteries = "itemMastery"
        case meta = "_meta"
    }
}

extension BaseItems: DecodableWithConfiguration {
    /// Decodes the container, giving its content the edition of its source.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Edition of each source, for the content that doesn't say which it is for.
    /// - Throws: `DecodingError` when the data is not valid.
    public init(from decoder: any Decoder, configuration: SourceEditions) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        items = try container.decodeContentsIfPresent(Item.self, forKey: .items, editions: configuration)
        properties = try container.decodeContentsIfPresent(
            ItemProperty.Rules.self,
            forKey: .properties,
            editions: configuration,
        )
        typeAdditions = try container.decodeContentsIfPresent(
            ItemType.AdditionalRules.self,
            forKey: .typeAdditions,
            editions: configuration,
        )
        entries = try container.decodeContentsIfPresent(ItemEntry.self, forKey: .entries, editions: configuration)
        masteries = try container.decodeContentsIfPresent(
            ItemMastery.Rules.self,
            forKey: .masteries,
            editions: configuration,
        )
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)

        // Give each type that shares the text of another that text.
        let types = try container.decodeContentsIfPresent(ItemType.Rules.self, forKey: .types, editions: configuration)
        self.types = try types.map { rules in
            guard let copyOf = rules.copyOf else { return rules }

            guard let parent = types.first(where: { $0.type == copyOf.value && $0.source == copyOf.source }) else {
                throw DecodingError.dataCorruptedError(
                    forKey: .types,
                    in: container,
                    debugDescription: "Copy of unknown type: \(copyOf.uid.string)",
                )
            }
            var rules = rules
            rules.entries = parent.entries
            return rules
        }
    }
}
