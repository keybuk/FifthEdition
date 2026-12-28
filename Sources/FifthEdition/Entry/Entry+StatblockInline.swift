//
//  Entry+StatblockInline.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Inline statblock, with its content embedded.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct StatblockInline: Equatable, Hashable, Sendable {
        /// Content of the statblock.
        public enum Content: Equatable, Hashable, Sendable {
            /// Rules for an action.
            case action(Action.Rules)

            /// Background.
            case background(Background)

            /// Boon granted by a supernatural being.
            case boon(Boon)

            /// Character option.
            case characterOption(CharacterOption)

            /// Rules for a condition.
            case condition(Condition.Rules)

            /// Creature.
            case creature(Creature)

            /// Cult.
            case cult(Cult)

            /// Deity.
            case deity(Deity)

            /// Rules for a disease.
            case disease(Disease.Rules)

            /// Feat.
            case feat(Feat)

            /// Hazard.
            case hazard(Hazard)

            /// Item.
            case item(FifthEdition.Item)

            /// Rules for a language.
            case language(Language.Rules)

            /// Legendary group.
            case legendaryGroup(LegendaryGroup)

            /// Object.
            case object(Object)

            /// Optional feature.
            case optionalFeature(OptionalFeature)

            /// Psionic talent or discipline.
            case psionic(Psionic)

            /// Recipe.
            case recipe(Recipe)

            /// Reward, such as a blessing or charm.
            case reward(Reward)

            /// Rule.
            case rule(Rule)

            /// Rules for a sense.
            case sense(Sense.Rules)

            /// Rules for a skill.
            case skill(Skill.Rules)

            /// Species.
            case species(Species)

            /// Spell.
            case spell(Spell)

            /// Rules for a status.
            case status(Status.Rules)

            /// Table.
            case table(FifthEdition.Table)

            /// Trap.
            case trap(Trap)

            /// Vehicle.
            case vehicle(Vehicle)

            /// Vehicle upgrade.
            case vehicleUpgrade(VehicleUpgrade)

            /// Content itself, for what all kinds of content have, such as its name.
            public var content: any PublishedContent {
                switch self {
                case let .action(value): value
                case let .background(value): value
                case let .boon(value): value
                case let .characterOption(value): value
                case let .condition(value): value
                case let .creature(value): value
                case let .cult(value): value
                case let .deity(value): value
                case let .disease(value): value
                case let .feat(value): value
                case let .hazard(value): value
                case let .item(value): value
                case let .language(value): value
                case let .legendaryGroup(value): value
                case let .object(value): value
                case let .optionalFeature(value): value
                case let .psionic(value): value
                case let .recipe(value): value
                case let .reward(value): value
                case let .rule(value): value
                case let .sense(value): value
                case let .skill(value): value
                case let .species(value): value
                case let .spell(value): value
                case let .status(value): value
                case let .table(value): value
                case let .trap(value): value
                case let .vehicle(value): value
                case let .vehicleUpgrade(value): value
                }
            }

            /// Kind of content.
            public var entity: Entity {
                // Without the module, `type` is the property of `Entry`.
                Swift.type(of: content).entity
            }
        }

        /// Content of the statblock.
        @Init(label: "_")
        public var statblock: Content

        /// Content that the statblock's is a copy of, or `nil` when it isn't a copy.
        ///
        /// The parent isn't available when an entry is decoded, so the content of a copy has only the properties that
        /// it states for itself. This isn't encoded.
        public var copyOf: UID?

        /// Sources the statblock depends on.
        public var dependencies: [String] = []

        /// Style of the statblock.
        public var style: Statblock.Style?

        /// Whether the statblock is collapsed by default.
        public var collapsed: Bool?
    }
}
