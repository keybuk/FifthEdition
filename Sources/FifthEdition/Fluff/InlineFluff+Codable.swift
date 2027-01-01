//
//  InlineFluff+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

import Foundation

extension InlineFluff: DecodableWithConfiguration {
    enum CodingKeys: String, CodingKey {
        case entries
        case images
    }

    /// Decodes inline fluff.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - entity: Kind of the fluff, which the keys of the references to other fluff depend on.
    /// - Throws: `DecodingError` when the data is not valid, or refers to fluff of another kind.
    init(from decoder: any Decoder, configuration entity: Entity) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        images = try container.decodeIfPresent([Entry.Image].self, forKey: .images) ?? []

        // {"_monsterFluff": {"name": "Goblin", "source": "MM"}}
        // {"entries": [...], "_appendMonsterFluff": {"name": "Goblin", "source": "MM"}}
        let name = entity.rawValue
        let replacementKey = DynamicCodingKey("_\(name)")
        let additionKey = DynamicCodingKey("_append\(name.prefix(1).uppercased())\(name.dropFirst())")
        let referenceContainer = try decoder.container(keyedBy: DynamicCodingKey.self)
        replacement = try referenceContainer.decodeIfPresent(FluffIdentifier.self, forKey: replacementKey)
        addition = try referenceContainer.decodeIfPresent(FluffIdentifier.self, forKey: additionKey)

        // A reference to the fluff of another kind of content would otherwise be lost.
        let knownKeys = [replacementKey.stringValue, additionKey.stringValue]
        for key in referenceContainer.allKeys
            where key.stringValue.hasPrefix("_") && !knownKeys.contains(key.stringValue)
        {
            throw DecodingError.dataCorruptedError(
                forKey: key,
                in: referenceContainer,
                debugDescription: "Unknown reference to fluff: \(key.stringValue)",
            )
        }
    }
}
