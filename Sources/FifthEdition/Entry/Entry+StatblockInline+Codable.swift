//
//  Entry+StatblockInline+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.StatblockInline: Codable {
    /// Coding keys of the content that say what it is a copy of.
    private enum CopyCodingKeys: String, CodingKey {
        case copy = "_copy"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        let entity = try container.decode(Entity.self, forKey: .statblockType)
        switch entity {
        case .action:
            // {"type": "statblockInline", "statblockType": "action", "statblockData": {...}}
            statblock = try .action(container.decode(Action.Rules.self, forKey: .statblockData))
        case .background:
            // {"type": "statblockInline", "statblockType": "background", "statblockData": {...}}
            statblock = try .background(container.decode(Background.self, forKey: .statblockData))
        case .boon:
            // {"type": "statblockInline", "statblockType": "boon", "statblockData": {...}}
            statblock = try .boon(container.decode(Boon.self, forKey: .statblockData))
        case .characterOption:
            // {"type": "statblockInline", "statblockType": "charoption", "statblockData": {...}}
            statblock = try .characterOption(container.decode(CharacterOption.self, forKey: .statblockData))
        case .condition:
            // {"type": "statblockInline", "statblockType": "condition", "statblockData": {...}}
            statblock = try .condition(container.decode(Condition.Rules.self, forKey: .statblockData))
        case .creature:
            // {"type": "statblockInline", "statblockType": "monster", "statblockData": {...}}
            statblock = try .creature(container.decode(Creature.self, forKey: .statblockData))
        case .cult:
            // {"type": "statblockInline", "statblockType": "cult", "statblockData": {...}}
            statblock = try .cult(container.decode(Cult.self, forKey: .statblockData))
        case .deity:
            // {"type": "statblockInline", "statblockType": "deity", "statblockData": {...}}
            statblock = try .deity(container.decode(Deity.self, forKey: .statblockData))
        case .disease:
            // {"type": "statblockInline", "statblockType": "disease", "statblockData": {...}}
            statblock = try .disease(container.decode(Disease.Rules.self, forKey: .statblockData))
        case .feat:
            // {"type": "statblockInline", "statblockType": "feat", "statblockData": {...}}
            statblock = try .feat(container.decode(Feat.self, forKey: .statblockData))
        case .hazard:
            // {"type": "statblockInline", "statblockType": "hazard", "statblockData": {...}}
            statblock = try .hazard(container.decode(Hazard.self, forKey: .statblockData))
        case .item:
            // {"type": "statblockInline", "statblockType": "item", "statblockData": {...}}
            statblock = try .item(container.decode(FifthEdition.Item.self, forKey: .statblockData))
        case .language:
            // {"type": "statblockInline", "statblockType": "language", "statblockData": {...}}
            statblock = try .language(container.decode(Language.Rules.self, forKey: .statblockData))
        case .legendaryGroup:
            // {"type": "statblockInline", "statblockType": "legendaryGroup", "statblockData": {...}}
            statblock = try .legendaryGroup(container.decode(LegendaryGroup.self, forKey: .statblockData))
        case .object:
            // {"type": "statblockInline", "statblockType": "object", "statblockData": {...}}
            statblock = try .object(container.decode(Object.self, forKey: .statblockData))
        case .optionalFeature:
            // {"type": "statblockInline", "statblockType": "optionalfeature", "statblockData": {...}}
            statblock = try .optionalFeature(container.decode(OptionalFeature.self, forKey: .statblockData))
        case .psionic:
            // {"type": "statblockInline", "statblockType": "psionic", "statblockData": {...}}
            statblock = try .psionic(container.decode(Psionic.self, forKey: .statblockData))
        case .recipe:
            // {"type": "statblockInline", "statblockType": "recipe", "statblockData": {...}}
            statblock = try .recipe(container.decode(Recipe.self, forKey: .statblockData))
        case .reward:
            // {"type": "statblockInline", "statblockType": "reward", "statblockData": {...}}
            statblock = try .reward(container.decode(Reward.self, forKey: .statblockData))
        case .rule:
            // {"type": "statblockInline", "statblockType": "variantrule", "statblockData": {...}}
            statblock = try .rule(container.decode(Rule.self, forKey: .statblockData))
        case .sense:
            // {"type": "statblockInline", "statblockType": "sense", "statblockData": {...}}
            statblock = try .sense(container.decode(Sense.Rules.self, forKey: .statblockData))
        case .skill:
            // {"type": "statblockInline", "statblockType": "skill", "statblockData": {...}}
            statblock = try .skill(container.decode(Skill.Rules.self, forKey: .statblockData))
        case .species:
            // {"type": "statblockInline", "statblockType": "race", "statblockData": {...}}
            statblock = try .species(container.decode(Species.self, forKey: .statblockData))
        case .spell:
            // {"type": "statblockInline", "statblockType": "spell", "statblockData": {...}}
            statblock = try .spell(container.decode(Spell.self, forKey: .statblockData))
        case .status:
            // {"type": "statblockInline", "statblockType": "status", "statblockData": {...}}
            statblock = try .status(container.decode(Status.Rules.self, forKey: .statblockData))
        case .table:
            // {"type": "statblockInline", "statblockType": "table", "statblockData": {...}}
            statblock = try .table(container.decode(FifthEdition.Table.self, forKey: .statblockData))
        case .trap:
            // {"type": "statblockInline", "statblockType": "trap", "statblockData": {...}}
            statblock = try .trap(container.decode(Trap.self, forKey: .statblockData))
        case .vehicle:
            // {"type": "statblockInline", "statblockType": "vehicle", "statblockData": {...}}
            statblock = try .vehicle(container.decode(Vehicle.self, forKey: .statblockData))
        case .vehicleUpgrade:
            // {"type": "statblockInline", "statblockType": "vehicleUpgrade", "statblockData": {...}}
            statblock = try .vehicleUpgrade(container.decode(VehicleUpgrade.self, forKey: .statblockData))
        default:
            throw DecodingError.dataCorruptedError(
                forKey: .statblockType,
                in: container,
                debugDescription: "Unknown content: \(entity.rawValue)",
            )
        }
        // {"_copy": {"name": "Goblin", "source": "MM", "_mod": {...}}, "name": "Goblin Boss", "source": "HB"}
        // The encoded content isn't a copy, so FifthEdition adds "_copyOf" beside it to say what it was one of.
        copyOf = try container.decodeIfPresent(UID.self, forKey: .copyOf)
            ?? container.nestedContainer(keyedBy: CopyCodingKeys.self, forKey: .statblockData)
            .decodeIfPresent(UID.self, forKey: .copy)
        dependencies = try container.decodeIfPresent([String].self, forKey: .dependencies) ?? []
        style = try container.decodeIfPresent(Entry.Statblock.Style.self, forKey: .style)
        collapsed = try container.decodeIfPresent(Bool.self, forKey: .collapsed)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(statblock.entity, forKey: .statblockType)
        switch statblock {
        case let .action(value): try container.encode(value, forKey: .statblockData)
        case let .background(value): try container.encode(value, forKey: .statblockData)
        case let .boon(value): try container.encode(value, forKey: .statblockData)
        case let .characterOption(value): try container.encode(value, forKey: .statblockData)
        case let .condition(value): try container.encode(value, forKey: .statblockData)
        case let .creature(value): try container.encode(value, forKey: .statblockData)
        case let .cult(value): try container.encode(value, forKey: .statblockData)
        case let .deity(value): try container.encode(value, forKey: .statblockData)
        case let .disease(value): try container.encode(value, forKey: .statblockData)
        case let .feat(value): try container.encode(value, forKey: .statblockData)
        case let .hazard(value): try container.encode(value, forKey: .statblockData)
        case let .item(value): try container.encode(value, forKey: .statblockData)
        case let .language(value): try container.encode(value, forKey: .statblockData)
        case let .legendaryGroup(value): try container.encode(value, forKey: .statblockData)
        case let .object(value): try container.encode(value, forKey: .statblockData)
        case let .optionalFeature(value): try container.encode(value, forKey: .statblockData)
        case let .psionic(value): try container.encode(value, forKey: .statblockData)
        case let .recipe(value): try container.encode(value, forKey: .statblockData)
        case let .reward(value): try container.encode(value, forKey: .statblockData)
        case let .rule(value): try container.encode(value, forKey: .statblockData)
        case let .sense(value): try container.encode(value, forKey: .statblockData)
        case let .skill(value): try container.encode(value, forKey: .statblockData)
        case let .species(value): try container.encode(value, forKey: .statblockData)
        case let .spell(value): try container.encode(value, forKey: .statblockData)
        case let .status(value): try container.encode(value, forKey: .statblockData)
        case let .table(value): try container.encode(value, forKey: .statblockData)
        case let .trap(value): try container.encode(value, forKey: .statblockData)
        case let .vehicle(value): try container.encode(value, forKey: .statblockData)
        case let .vehicleUpgrade(value): try container.encode(value, forKey: .statblockData)
        }
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
        try container.encodeIfPresent(!dependencies.isEmpty ? dependencies : nil, forKey: .dependencies)
        try container.encodeIfPresent(style, forKey: .style)
        try container.encodeIfPresent(collapsed, forKey: .collapsed)
    }
}
