//
//  Copy+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Copy: Decodable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case templates = "_templates"
        case preserve = "_preserve"
        case change = "_mod"
    }

    public init(from decoder: any Decoder) throws {
        // {"name": "Goblin", "source": "MM", "_templates": [{"name": "Zombie", "source": "MM"}], "_preserve": {...}}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        uid = try UID(container.decode(String.self, forKey: .name),
                      source: container.decode(String.self, forKey: .source))
        templates = try container.decodeIfPresent([UID].self, forKey: .templates) ?? []

        // {"page": true}, or {"*": true} for every property.
        let preserves = try container.decodeIfPresent([String: Bool].self, forKey: .preserve) ?? [:]
        preserve = try preserves.keys.reduce(into: []) { preserve, key in
            if key == "*" {
                preserve.formUnion(Content.PreservableProperty.allCases)
            } else if let property = Content.PreservableProperty(rawValue: key) {
                preserve.insert(property)
            } else if !["fluff", "foundryTokenSubjectHref", "tokenHref"].contains(key) {
                // A copy takes the artwork and fluff of its parent whether it preserves them or not.
                throw DecodingError.dataCorruptedError(forKey: .preserve,
                                                       in: container,
                                                       debugDescription: "Unknown preserved property: \(key)")
            }
        }
    }
}
