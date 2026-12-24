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

            /// Character option.
            case characterOption(CharacterOption)

            /// Rules for a condition.
            case condition(Condition.Rules)

            /// Creature.
            case creature(Creature)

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

            // TODO: other statblock types, such as `deity`, `recipe` and `reward`.

            /// Statblock of any other type, holding only the name of the type.
            case other(String)

            /// Name of the type of content.
            public var statblockType: String {
                switch self {
                case .action: "action"
                case .background: "background"
                case .characterOption: "charoption"
                case .condition: "condition"
                case .creature: "monster"
                case .disease: "disease"
                case .feat: "feat"
                case .hazard: "hazard"
                case .item: "item"
                case .language: "language"
                case .legendaryGroup: "legendaryGroup"
                case .object: "object"
                case .optionalFeature: "optionalfeature"
                case .rule: "variantrule"
                case .sense: "sense"
                case .skill: "skill"
                case .species: "race"
                case .spell: "spell"
                case .status: "status"
                case .table: "table"
                case .trap: "trap"
                case .vehicle: "vehicle"
                case .vehicleUpgrade: "vehicleUpgrade"
                case let .other(type): type
                }
            }
        }

        /// Content of the statblock.
        @Init(label: "_")
        public var statblock: Content

        /// Sources the statblock depends on.
        public var dependencies: [String] = []

        /// Rendering style.
        public var style: String?

        /// Whether the statblock is collapsed by default.
        public var collapsed: Bool?
    }
}
