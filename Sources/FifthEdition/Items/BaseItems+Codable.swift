//
//  BaseItems+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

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

extension BaseItems: Decodable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        items = try container.decodeIfPresent([Item].self, forKey: .items) ?? []
        properties = try container.decodeIfPresent([ItemProperty.Rules].self, forKey: .properties) ?? []
        typeAdditions = try container.decodeIfPresent([ItemType.AdditionalRules].self, forKey: .typeAdditions) ?? []
        entries = try container.decodeIfPresent([ItemEntry].self, forKey: .entries) ?? []
        masteries = try container.decodeIfPresent([ItemMastery.Rules].self, forKey: .masteries) ?? []
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)

        // Give each type that shares the text of another that text.
        let types = try container.decodeIfPresent([ItemType.Rules].self, forKey: .types) ?? []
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
