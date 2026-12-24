//
//  BaseItems+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension BaseItems {
    enum CodingKeys: String, CodingKey {
        case item = "baseitem"
        case property = "itemProperty"
        case type = "itemType"
        case typeAddition = "itemTypeAdditionalEntries"
        case entry = "itemEntry"
        case mastery = "itemMastery"
        case meta = "_meta"
    }
}

extension BaseItems: Decodable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        item = try container.decodeIfPresent([Item].self, forKey: .item) ?? []
        property = try container.decodeIfPresent([ItemProperty.Rules].self, forKey: .property) ?? []
        typeAddition = try container.decodeIfPresent([ItemType.AdditionalRules].self, forKey: .typeAddition) ?? []
        entry = try container.decodeIfPresent([ItemEntry].self, forKey: .entry) ?? []
        mastery = try container.decodeIfPresent([ItemMastery.Rules].self, forKey: .mastery) ?? []
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)

        // Give each type that shares the text of another that text.
        let types = try container.decodeIfPresent([ItemType.Rules].self, forKey: .type) ?? []
        type = try types.map { rules in
            guard let copyOf = rules.copyOf else { return rules }

            guard let parent = types.first(where: { $0.type == copyOf.value && $0.source == copyOf.source }) else {
                throw DecodingError.dataCorruptedError(
                    forKey: .type,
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
