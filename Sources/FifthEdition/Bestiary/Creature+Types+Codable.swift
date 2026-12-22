//
//  Creature+Types+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension Creature.Types: Codable {
    public init(from decoder: any Decoder) throws {
        // Value is a CreatureType string, or an object whose type is a CreatureType string or a choice of them.
        if let value = try? decoder.singleValueContainer().decode(CreatureType.self) {
            self.init(value)
            return
        }

        let container = try decoder.container(keyedBy: Creature.TypeCodingKeys.self)
        if let value = try? container.decode(CreatureType.self, forKey: .type) {
            self.init(value)
        } else {
            let chooseContainer = try container.nestedContainer(keyedBy: Creature.ChooseCodingKeys.self, forKey: .type)
            try self.init(chooseContainer.decode(Set<CreatureType>.self, forKey: .choose))
        }

        isHidden = try container.decodeIfPresent(Bool.self, forKey: .isHidden) ?? false
        swarmSize = try container.decodeIfPresent(Size.self, forKey: .swarmSize)
        tags = try container.decodeIfPresent(Set<Tag>.self, forKey: .tags) ?? []
        note = try container.decodeIfPresent(String.self, forKey: .note)
    }

    public func encode(to encoder: any Encoder) throws {
        if isCodedAsCreatureType {
            var container = encoder.singleValueContainer()
            try container.encode(types.first)
        } else {
            var container = encoder.container(keyedBy: Creature.TypeCodingKeys.self)
            try encode(to: &container)
        }
    }
}

extension Creature.Types {
    /// Whether the value is coded as its ``CreatureType`` alone, because it has only one and no other properties.
    var isCodedAsCreatureType: Bool {
        types.count == 1 && !isHidden && swarmSize == nil && tags.isEmpty && note == nil
    }

    /// Encodes the value into a container whose keys a creature shares with its sidekick properties.
    /// - Parameter container: Container to encode into.
    /// - Throws: `EncodingError` when a property is not valid.
    func encode(to container: inout KeyedEncodingContainer<Creature.TypeCodingKeys>) throws {
        // type is a single CreatureType, or an object holding a choice of them.
        if types.count == 1 {
            try container.encode(types.first, forKey: .type)
        } else {
            var chooseContainer = container.nestedContainer(keyedBy: Creature.ChooseCodingKeys.self, forKey: .type)
            try chooseContainer.encode(types, forKey: .choose)
        }

        try container.encodeIfPresent(isHidden ? true : nil, forKey: .isHidden)
        try container.encodeIfPresent(swarmSize, forKey: .swarmSize)
        try container.encodeIfPresent(!tags.isEmpty ? tags : nil, forKey: .tags)
        try container.encodeIfPresent(note, forKey: .note)
    }
}
