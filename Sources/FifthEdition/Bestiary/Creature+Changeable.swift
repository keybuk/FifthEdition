//
//  Creature+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension Creature: Changeable {
    /// Returns the value with a change made.
    ///
    /// Variables in the text of the change are filled from the creature as it stands, then each property's changes
    /// are made in order, and the changes to the text of every list of entries last.
    ///
    /// ```swift
    /// let archer = try goblin.applying(Creature.Change(
    ///     languages: [.append(["Sylvan"])],
    ///     action: [.removeNamed(["Scimitar"])],
    /// ))
    /// ```
    ///
    /// - Parameter change: Change to make.
    /// - Returns: The changed creature.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: Change) throws(CopyError) -> Self {
        let change = try change.applying(.replaceVariables(copyVariables))
        var creature = self

        // Each property's changes.
        for setChange in change.damageVulnerabilities {
            try creature.damageVulnerabilities.apply(setChange)
        }
        for setChange in change.damageResistances {
            try creature.damageResistances.apply(setChange)
        }
        for setChange in change.damageImmunities {
            try creature.damageImmunities.apply(setChange)
        }
        for setChange in change.conditionImmunities {
            try creature.conditionImmunities.apply(setChange)
        }

        // Languages change as 5etools writes them, as a set of strings.
        var languages = Set(creature.languages.strings)
        for setChange in change.languages {
            try languages.apply(setChange)
        }
        creature.languages = Languages(strings: languages.sorted())

        for listChange in change.trait {
            try creature.trait.apply(listChange)
        }
        for listChange in change.actionHeader {
            try creature.actionHeader.apply(listChange)
        }
        for listChange in change.action {
            try creature.action.apply(listChange)
        }
        for listChange in change.bonusHeader {
            try creature.bonusHeader.apply(listChange)
        }
        for listChange in change.bonus {
            try creature.bonus.apply(listChange)
        }
        for listChange in change.reactionHeader {
            try creature.reactionHeader.apply(listChange)
        }
        for listChange in change.reaction {
            try creature.reaction.apply(listChange)
        }
        for listChange in change.legendaryHeader {
            try creature.legendaryHeader.apply(listChange)
        }
        for listChange in change.legendary {
            try creature.legendary.apply(listChange)
        }
        for listChange in change.mythicHeader {
            try creature.mythicHeader.apply(listChange)
        }
        for listChange in change.mythic {
            try creature.mythic.apply(listChange)
        }
        for setChange in change.miscTags {
            try creature.miscTags.apply(setChange)
        }

        // Then the text of every list of entries.
        for textChange in change.entries {
            creature.trait = try creature.trait.applying(each: textChange)
            creature.actionHeader = try creature.actionHeader.applying(each: textChange)
            creature.action = try creature.action.applying(each: textChange)
            creature.bonusHeader = try creature.bonusHeader.applying(each: textChange)
            creature.bonus = try creature.bonus.applying(each: textChange)
            creature.reactionHeader = try creature.reactionHeader.applying(each: textChange)
            creature.reaction = try creature.reaction.applying(each: textChange)
            creature.legendaryHeader = try creature.legendaryHeader.applying(each: textChange)
            creature.legendary = try creature.legendary.applying(each: textChange)
            creature.mythicHeader = try creature.mythicHeader.applying(each: textChange)
            creature.mythic = try creature.mythic.applying(each: textChange)
        }
        return creature
    }
}
