//
//  Copy+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Copy: Decodable {
    enum CodingKeys: String, CodingKey {
        case templates = "_templates"
        case preserve = "_preserve"
        case change = "_mod"
    }

    public init(from decoder: any Decoder) throws {
        // {"name": "Goblin", "source": "MM", "_templates": [{"name": "Zombie", "source": "MM"}], "_preserve": {...}}
        try self.init(from: decoder, of: Content.Identifier(from: decoder))
    }

    /// Decodes everything but the identifier, which a version doesn't write because it follows from where it is.
    /// - Parameters:
    ///   - decoder: Decoder for the copy.
    ///   - identifier: Identifier of the parent that the copy starts from.
    /// - Throws: `DecodingError` when the data is not valid.
    init(from decoder: any Decoder, of identifier: Content.Identifier) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.identifier = identifier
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
