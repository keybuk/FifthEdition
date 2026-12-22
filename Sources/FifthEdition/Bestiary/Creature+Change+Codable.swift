//
//  Creature+Change+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation

extension Creature.Change: Decodable {
    enum CodingKeys: String, CodingKey {
        case damageVulnerabilities = "vulnerable"
        case damageResistances = "resist"
        case damageImmunities = "immune"
        case conditionImmunities = "conditionImmune"
        case languages
        case trait
        case actionHeader
        case action
        case bonusHeader
        case bonus
        case reactionHeader
        case reaction
        case legendaryHeader
        case legendary
        case mythicHeader
        case mythic
        case miscTags
        case entries = "*"
    }

    public init(from decoder: any Decoder) throws {
        // Changes the creature can't make yet would otherwise be lost.
        // TODO: Change variants, once creatures have them; until then they are left out, as the creature's own are.
        let keysContainer = try decoder.container(keyedBy: DynamicCodingKey.self)
        for codingKey in keysContainer.allKeys
            where CodingKeys(stringValue: codingKey.stringValue) == nil && codingKey.stringValue != "variant"
        {
            throw DecodingError.dataCorruptedError(forKey: codingKey,
                                                   in: keysContainer,
                                                   debugDescription: "Unknown change: \(codingKey.stringValue)")
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        damageVulnerabilities = try container.decodeChanges(forKey: .damageVulnerabilities,
                                                            configuration: .damageVulnerability)
        damageResistances = try container.decodeChanges(forKey: .damageResistances, configuration: .damageResistance)
        damageImmunities = try container.decodeChanges(forKey: .damageImmunities, configuration: .damageImmunity)
        conditionImmunities = try container.decodeChanges(forKey: .conditionImmunities,
                                                          configuration: .conditionImmunity)
        languages = try container.decodeChanges(forKey: .languages)
        trait = try container.decodeChanges(forKey: .trait)
        actionHeader = try container.decodeChanges(forKey: .actionHeader)
        action = try container.decodeChanges(forKey: .action)
        bonusHeader = try container.decodeChanges(forKey: .bonusHeader)
        bonus = try container.decodeChanges(forKey: .bonus)
        reactionHeader = try container.decodeChanges(forKey: .reactionHeader)
        reaction = try container.decodeChanges(forKey: .reaction)
        legendaryHeader = try container.decodeChanges(forKey: .legendaryHeader)
        legendary = try container.decodeChanges(forKey: .legendary)
        mythicHeader = try container.decodeChanges(forKey: .mythicHeader)
        mythic = try container.decodeChanges(forKey: .mythic)
        miscTags = try container.decodeChanges(forKey: .miscTags, configuration: .tag)
        entries = try container.decodeChanges(forKey: .entries)
    }
}

private extension KeyedDecodingContainer<Creature.Change.CodingKeys> {
    /// Decodes the changes to one property, which the data may write as a single change.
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

    /// Decodes the changes to one set property, whose items decode with a configuration, which the data may write as a
    /// single change.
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
