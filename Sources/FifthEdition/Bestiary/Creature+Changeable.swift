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
        for sizeChange in change.size {
            switch sizeChange {
            case let .limit(to: limit):
                // A size larger than the limit is left out, and the limit taken when none is left.
                creature.size.sizes = creature.size.sizes.filter { $0 <= limit }
                if creature.size.sizes.isEmpty {
                    creature.size.sizes = [limit]
                }
            case .removeNote:
                creature.size.note = nil
            }
        }

        for hitPointsChange in change.hitPoints {
            switch (hitPointsChange, creature.hitPoints) {
            case let (.multiplyAverage(scalar, roundingDown), .hp(dice, given, isTemporary)?):
                let scaled = Double(given ?? dice.average) * scalar
                let average = Int(scaled.rounded(roundingDown ? .down : .toNearestOrAwayFromZero))
                creature.hitPoints = .hp(dice,
                                         given: average != dice.average ? average : nil,
                                         isTemporary: isTemporary)
            case let (.multiplyAverage(scalar, roundingDown), .other(average, formula, isTemporary)?):
                let average = Double(average) * scalar
                creature.hitPoints = .other(Int(average.rounded(roundingDown ? .down : .toNearestOrAwayFromZero)),
                                            formula: formula,
                                            isTemporary: isTemporary)
            case let (.multiplyAverage(scalar, roundingDown), .fixed(value)?):
                let value = Double(value) * scalar
                creature.hitPoints = .fixed(Int(value.rounded(roundingDown ? .down : .toNearestOrAwayFromZero)))
            case (.removeAll, _):
                creature.hitPoints = nil
            case let (.wrapFormula(prefix, suffix), .hp(dice, given, isTemporary)?):
                creature.hitPoints = HitPoints(average: given ?? dice.average,
                                               formula: prefix + dice.string + suffix,
                                               isTemporary: isTemporary)
            case let (.wrapFormula(prefix, suffix), .other(average, formula, isTemporary)?):
                creature.hitPoints = HitPoints(average: average,
                                               formula: prefix + formula + suffix,
                                               isTemporary: isTemporary)
            case (.multiplyAverage, .special?), (.multiplyAverage, nil),
                 (.wrapFormula, .fixed?), (.wrapFormula, .special?), (.wrapFormula, nil):
                // Special hit points have no average or formula to change, as in 5etools; fixed ones have no formula.
                break
            }
        }

        // Proficiency adds to the ability modifier, as the creature stands when the change is made.
        for bonusChange in change.savingThrows {
            if case .removeAll = bonusChange {
                creature.savingThrows = [:]
            } else {
                let variables = creature.copyVariables
                creature.savingThrows.savingThrows.apply(
                    bonusChange,
                    proficiencyBonus: variables.proficiencyBonus,
                    abilityModifiers: Ability.allCases.reduce(into: [:]) { modifiers, ability in
                        modifiers[ability] = variables.abilityModifiers[ability] ?? 0
                    },
                )
            }
        }
        for bonusChange in change.skills {
            if case .removeAll = bonusChange {
                creature.skills = [:]
            } else {
                let variables = creature.copyVariables
                creature.skills.skills.apply(
                    bonusChange,
                    proficiencyBonus: variables.proficiencyBonus,
                    abilityModifiers: Skill.allCases.reduce(into: [:]) { modifiers, skill in
                        modifiers[skill] = variables.abilityModifiers[skill.ability] ?? 0
                    },
                )
            }
        }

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

        // A sense the creature has takes the longer range.
        for senseChange in change.senses {
            if case let .append(senses) = senseChange {
                for case let .sense(sense, range, _) in senses {
                    let existing = creature.senses.first { existing in
                        if case .sense(sense, _, _) = existing { true } else { false }
                    }
                    if let existing, case let .sense(_, existingRange, _) = existing {
                        guard existingRange < range else { continue }
                        creature.senses.remove(existing)
                    }
                    creature.senses.insert(.sense(sense, range: range))
                }
            }
        }

        // Languages change as 5etools writes them, as a set of strings.
        var languages = Set(creature.languages.strings)
        for setChange in change.languages {
            try languages.apply(setChange)
        }
        creature.languages = Languages(strings: languages.sorted())

        // A creature that states no experience points starts from those of its challenge rating.
        for challengeChange in change.challenge {
            if case let .multiplyExperiencePoints(scalar, roundingDown) = challengeChange,
               var encounter = creature.challenge?.encounter
            {
                let experiencePoints = if case let .xp(xp)? = encounter.experiencePoints {
                    xp
                } else if let challengeRating = encounter.challengeRating,
                          case let .xp(xp)? = ExperiencePoints(challengeRating)
                {
                    xp
                } else {
                    0
                }
                let multiplied = Double(experiencePoints) * scalar
                encounter
                    .experiencePoints = .xp(Int(multiplied.rounded(roundingDown ? .down : .toNearestOrAwayFromZero)))
                creature.challenge?.encounter = encounter
            }
        }

        for listChange in change.spellcasting {
            try creature.spellcasting.apply(listChange)
        }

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
        for listChange in change.variants {
            try creature.variants.apply(listChange)
        }
        for setChange in change.spellcastingTags {
            try creature.spellcastingTags.apply(setChange)
        }
        for setChange in change.traitTags {
            try creature.traitTags.apply(setChange)
        }
        for setChange in change.actionTags {
            try creature.actionTags.apply(setChange)
        }
        for setChange in change.senseTags {
            try creature.senseTags.apply(setChange)
        }
        for setChange in change.languageTags {
            try creature.languageTags.apply(setChange)
        }
        for setChange in change.miscTags {
            try creature.miscTags.apply(setChange)
        }
        for setChange in change.damageDealt {
            try creature.damageDealt.apply(setChange)
        }
        for setChange in change.damageDealtSpell {
            try creature.damageDealtSpell.apply(setChange)
        }
        for setChange in change.damageDealtLegendary {
            try creature.damageDealtLegendary.apply(setChange)
        }
        for setChange in change.conditionInflict {
            try creature.conditionInflict.apply(setChange)
        }
        for setChange in change.conditionInflictLegendary {
            try creature.conditionInflictLegendary.apply(setChange)
        }
        for setChange in change.conditionInflictSpell {
            try creature.conditionInflictSpell.apply(setChange)
        }
        for setChange in change.savingThrowForced {
            try creature.savingThrowForced.apply(setChange)
        }
        for setChange in change.savingThrowForcedLegendary {
            try creature.savingThrowForcedLegendary.apply(setChange)
        }
        for setChange in change.savingThrowForcedSpell {
            try creature.savingThrowForcedSpell.apply(setChange)
        }
        for setChange in change.equipment {
            try creature.equipment.apply(setChange)
        }

        // Then the text of every list of entries.
        for textChange in change.entries {
            creature.spellcasting = try creature.spellcasting.applying(each: .text(textChange))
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
            creature.variants = try creature.variants.applying(each: textChange)
        }
        return creature
    }
}

private extension Dictionary where Value == AbilityModifier {
    /// Makes a change to the bonuses.
    /// - Parameters:
    ///   - change: Change to make.
    ///   - proficiencyBonus: Proficiency bonus of the creature.
    ///   - abilityModifiers: Modifier of the ability for each key.
    mutating func apply(_ change: BonusChange<Key>, proficiencyBonus: Int, abilityModifiers: [Key: Int]) {
        switch change {
        case let .add(amount, key?):
            if case let .modifier(modifier)? = self[key] {
                self[key] = .modifier(modifier + amount)
            }
        case let .add(amount, nil):
            for (key, value) in self {
                if case let .modifier(modifier) = value {
                    self[key] = .modifier(modifier + amount)
                }
            }
        case let .addProficiency(proficiencies):
            // A bonus is kept where it is higher.
            for (key, proficiency) in proficiencies {
                let bonus = proficiency.rawValue * proficiencyBonus + (abilityModifiers[key] ?? 0)
                if case let .modifier(modifier)? = self[key], modifier >= bonus { continue }
                if case .special? = self[key] { continue }
                self[key] = .modifier(bonus)
            }
        case .removeAll:
            removeAll()
        }
    }
}
