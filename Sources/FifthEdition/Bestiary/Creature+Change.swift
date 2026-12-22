//
//  Creature+Change.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import MemberwiseInit

public extension Creature {
    /// Changes that a copy makes to a creature.
    ///
    /// Each property holds the changes to the creature property of the same name, made in order. The changes to the
    /// text of every list of entries come last.
    ///
    /// ```swift
    /// var creature = goblin
    /// try creature.apply(Creature.Change(
    ///     languages: [.append(["Sylvan"])],
    ///     action: [.removeNamed(["Scimitar"])],
    /// ))
    /// ```
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Change: Equatable, Hashable, Sendable {
        /// Changes to the creature's size.
        public var size: [SizeChange] = []

        /// Changes to the creature's hit points.
        public var hitPoints: [HitPointsChange] = []

        /// Changes to the creature's saving throw bonuses.
        public var savingThrows: [BonusChange<Ability>] = []

        /// Changes to the creature's skill bonuses.
        public var skills: [BonusChange<Skill>] = []

        /// Changes to the creature's damage vulnerabilities.
        public var damageVulnerabilities: [SetChange<Susceptible>] = []

        /// Changes to the creature's damage resistances.
        public var damageResistances: [SetChange<Susceptible>] = []

        /// Changes to the creature's damage immunities.
        public var damageImmunities: [SetChange<Susceptible>] = []

        /// Changes to the creature's condition immunities.
        public var conditionImmunities: [SetChange<Susceptible>] = []

        /// Changes to the creature's senses.
        public var senses: [SenseChange] = []

        /// Changes to the languages the creature speaks or understands, each as a string such as "Common".
        public var languages: [SetChange<String>] = []

        /// Changes to the creature's challenge.
        public var challenge: [ChallengeChange] = []

        /// Changes to the creature's spellcasting entries.
        public var spellcasting: [ListChange<Spellcasting>] = []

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
