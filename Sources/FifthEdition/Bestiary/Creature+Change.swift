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

        /// Changes to the creature's variants.
        public var variants: [ListChange<Variant>] = []

        /// Changes to the tags of the creature's kinds of spellcasting.
        public var spellcastingTags: [SetChange<SpellcastingTag>] = []

        /// Changes to the tags of the creature's common traits.
        public var traitTags: [SetChange<TraitTag>] = []

        /// Changes to the tags of the creature's common actions.
        public var actionTags: [SetChange<ActionTag>] = []

        /// Changes to the tags of the creature's senses.
        public var senseTags: [SetChange<Sense>] = []

        /// Changes to the tags of the creature's languages.
        public var languageTags: [SetChange<LanguageTag>] = []

        /// Changes to the creature's miscellaneous tags.
        public var miscTags: [SetChange<MiscTag>] = []

        /// Changes to the types of damage the creature deals with its traits and actions.
        public var damageDealt: [SetChange<Damage>] = []

        /// Changes to the types of damage the creature deals with its spells.
        public var damageDealtSpell: [SetChange<Damage>] = []

        /// Changes to the types of damage the creature deals with its legendary actions.
        public var damageDealtLegendary: [SetChange<Damage>] = []

        /// Changes to the conditions the creature inflicts with its traits and actions.
        public var conditionInflict: [SetChange<Condition>] = []

        /// Changes to the conditions the creature inflicts with its legendary actions.
        public var conditionInflictLegendary: [SetChange<Condition>] = []

        /// Changes to the conditions the creature inflicts with its spells.
        public var conditionInflictSpell: [SetChange<Condition>] = []

        /// Changes to the saving throws the creature forces with its traits and actions.
        public var savingThrowForced: [SetChange<Ability>] = []

        /// Changes to the saving throws the creature forces with its legendary actions.
        public var savingThrowForcedLegendary: [SetChange<Ability>] = []

        /// Changes to the saving throws the creature forces with its spells.
        public var savingThrowForcedSpell: [SetChange<Ability>] = []

        /// Changes to the items attached to the creature.
        public var equipment: [SetChange<String>] = []

        /// Changes to the text of every list of entries, made after the other changes.
        public var entries: [TextChange] = []
    }
}

public extension Creature.Change {
    /// Returns the changes of both, those of `lhs` first.
    ///
    /// ```swift
    /// let change = Creature.Change(languages: [.append(["Common"])])
    ///     + Creature.Change(languages: [.append(["Draconic"])])
    /// change.languages  // [.append(["Common"]), .append(["Draconic"])]
    /// ```
    ///
    /// - Parameters:
    ///   - lhs: Changes to make first.
    ///   - rhs: Changes to make after them.
    /// - Returns: The changes of both.
    static func + (lhs: Self, rhs: Self) -> Self {
        var result = lhs
        result += rhs
        return result
    }

    /// Appends the changes of `rhs` after those of `lhs`.
    ///
    /// - Parameters:
    ///   - lhs: Changes to make first.
    ///   - rhs: Changes to make after them.
    static func += (lhs: inout Self, rhs: Self) {
        lhs.size += rhs.size
        lhs.hitPoints += rhs.hitPoints
        lhs.savingThrows += rhs.savingThrows
        lhs.skills += rhs.skills
        lhs.damageVulnerabilities += rhs.damageVulnerabilities
        lhs.damageResistances += rhs.damageResistances
        lhs.damageImmunities += rhs.damageImmunities
        lhs.conditionImmunities += rhs.conditionImmunities
        lhs.senses += rhs.senses
        lhs.languages += rhs.languages
        lhs.challenge += rhs.challenge
        lhs.spellcasting += rhs.spellcasting
        lhs.trait += rhs.trait
        lhs.actionHeader += rhs.actionHeader
        lhs.action += rhs.action
        lhs.bonusHeader += rhs.bonusHeader
        lhs.bonus += rhs.bonus
        lhs.reactionHeader += rhs.reactionHeader
        lhs.reaction += rhs.reaction
        lhs.legendaryHeader += rhs.legendaryHeader
        lhs.legendary += rhs.legendary
        lhs.mythicHeader += rhs.mythicHeader
        lhs.mythic += rhs.mythic
        lhs.variants += rhs.variants
        lhs.spellcastingTags += rhs.spellcastingTags
        lhs.traitTags += rhs.traitTags
        lhs.actionTags += rhs.actionTags
        lhs.senseTags += rhs.senseTags
        lhs.languageTags += rhs.languageTags
        lhs.miscTags += rhs.miscTags
        lhs.damageDealt += rhs.damageDealt
        lhs.damageDealtSpell += rhs.damageDealtSpell
        lhs.damageDealtLegendary += rhs.damageDealtLegendary
        lhs.conditionInflict += rhs.conditionInflict
        lhs.conditionInflictLegendary += rhs.conditionInflictLegendary
        lhs.conditionInflictSpell += rhs.conditionInflictSpell
        lhs.savingThrowForced += rhs.savingThrowForced
        lhs.savingThrowForcedLegendary += rhs.savingThrowForcedLegendary
        lhs.savingThrowForcedSpell += rhs.savingThrowForcedSpell
        lhs.equipment += rhs.equipment
        lhs.entries += rhs.entries
    }
}
