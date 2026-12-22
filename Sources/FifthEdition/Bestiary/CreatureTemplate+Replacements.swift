//
//  CreatureTemplate+Replacements.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import MemberwiseInit

public extension CreatureTemplate {
    /// Values that a template replaces, leaving the rest of the creature alone.
    ///
    /// Each value is `nil` when the template leaves it alone. A copy that applies the template keeps the values it
    /// states itself.
    ///
    /// ```swift
    /// let replacements = CreatureTemplate.Replacements(
    ///     size: [.medium],
    ///     type: Creature.Types(.humanoid, tags: ["aarakocra"]),
    ///     speeds: [.walk: [30], .fly: [50]],
    /// )
    /// ```
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Replacements: Equatable, Hashable, Sendable {
        /// Sizes of the creature.
        public var size: Set<Size>?

        /// Type of the creature.
        public var type: Creature.Types?

        /// Speeds of the creature.
        public var speeds: Creature.Speeds?

        /// Intelligence score of the creature.
        public var intelligence: AbilityScore?

        /// Legendary group of the creature.
        public var legendaryGroup: Creature.LegendaryGroup?
    }
}
