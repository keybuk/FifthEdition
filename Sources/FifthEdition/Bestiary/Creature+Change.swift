//
//  Creature+Change.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import MemberwiseInit

public extension Creature {
    /// Changes that a copy makes to a creature, as the `_mod` block of a `_copy`.
    ///
    /// Each property holds the changes to the creature property of the same name, made in order. The changes to the
    /// text of every list of entries, as the `*` key, come last.
    ///
    /// ```swift
    /// var creature = goblin
    /// try creature.apply(Creature.Change(
    ///     languages: [.append(["Sylvan"])],
    ///     action: [.removeNamed(["Scimitar"])],
    /// ))
    /// ```
    ///
    /// ## Format
    /// A JSON object keyed by the property each list changes, as the data names it (`resist`, `trait`, ...); each
    /// value is one change or an array of them. The key `*` holds text changes for every list of entries. Any other
    /// key fails to decode.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Change: Equatable, Hashable, Sendable {
        /// Changes to the creature's damage vulnerabilities.
        public var damageVulnerabilities: [SetChange<Susceptible>] = []

        /// Changes to the creature's damage resistances.
        public var damageResistances: [SetChange<Susceptible>] = []

        /// Changes to the creature's damage immunities.
        public var damageImmunities: [SetChange<Susceptible>] = []

        /// Changes to the creature's condition immunities.
        public var conditionImmunities: [SetChange<Susceptible>] = []

        /// Changes to the languages the creature speaks or understands, as they are written in the data.
        public var languages: [ListChange<String>] = []

        /// Changes to the creature's special traits.
        public var trait: [ListChange<Trait>] = []

        /// Changes to the entries before the creature's actions.
        public var actionHeader: [ListChange<Entry>] = []

        /// Changes to the creature's actions.
        public var action: [ListChange<Action>] = []

        /// Changes to the entries before the creature's bonus actions.
        public var bonusHeader: [ListChange<Entry>] = []

        /// Changes to the creature's bonus actions.
        public var bonus: [ListChange<Action>] = []

        /// Changes to the entries before the creature's reactions.
        public var reactionHeader: [ListChange<Entry>] = []

        /// Changes to the creature's reactions.
        public var reaction: [ListChange<Action>] = []

        /// Changes to the entries before the creature's legendary actions.
        public var legendaryHeader: [ListChange<Entry>] = []

        /// Changes to the creature's legendary actions.
        public var legendary: [ListChange<Action>] = []

        /// Changes to the entries before the creature's mythic actions.
        public var mythicHeader: [ListChange<Entry>] = []

        /// Changes to the creature's mythic actions.
        public var mythic: [ListChange<Action>] = []

        /// Changes to the creature's miscellaneous tags.
        public var miscTags: [SetChange<MiscTag>] = []

        /// Changes to the text of every list of entries, made after the other changes.
        public var entries: [TextChange] = []
    }
}
