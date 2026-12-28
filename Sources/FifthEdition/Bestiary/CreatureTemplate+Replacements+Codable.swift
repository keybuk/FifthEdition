//
//  CreatureTemplate+Replacements+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation

extension CreatureTemplate.Replacements: Codable {
    public init(from decoder: any Decoder) throws {
        // Keys are those of a creature, and any that a template can't replace throws.
        let container = try decoder.container(keyedBy: DynamicCodingKey.self)
        self.init()
        for key in container.allKeys {
            switch Creature.CodingKeys(stringValue: key.stringValue) {
            case .size: size = try container.decode(Set<Size>.self, forKey: key)
            case .type: type = try container.decode(CreatureTypes.self, forKey: key)
            case .speeds: speeds = try container.decode(Speeds.self, forKey: key)
            case .int: intelligence = try container.decode(AbilityScore.self, forKey: key)
            case .legendaryGroup: legendaryGroup = try container.decode(UID.self, forKey: key)
            default:
                throw DecodingError.dataCorruptedError(forKey: key,
                                                       in: container,
                                                       debugDescription: "Unknown replacement: \(key.stringValue)")
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Creature.CodingKeys.self)
        try container.encodeIfPresent(size?.sorted(), forKey: .size)
        try container.encodeIfPresent(type, forKey: .type)
        try container.encodeIfPresent(speeds, forKey: .speeds)
        try container.encodeIfPresent(intelligence, forKey: .int)
        try container.encodeIfPresent(legendaryGroup, forKey: .legendaryGroup, configuration: .object)
    }
}
