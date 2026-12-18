//
//  StringInterpolation+Bestiary.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/14/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: Ability

    /// Appends a formatted ``FifthEdition/Ability``.
    ///
    /// - Parameter ability: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ ability: Ability) {
        appendInterpolation(ability, format: .ability().attributed)
    }

    /// Appends a ``FifthEdition/Ability``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - ability: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ ability: Ability, format: Ability.FormatStyle) {
        appendInterpolation(ability, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/AbilityModifier``.
    ///
    /// - Parameter abilityModifier: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ abilityModifier: AbilityModifier) {
        appendInterpolation(abilityModifier, format: .abilityModifier.attributed)
    }

    /// Appends a ``FifthEdition/AbilityModifier``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - abilityModifier: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ abilityModifier: AbilityModifier, format: AbilityModifier.FormatStyle) {
        appendInterpolation(abilityModifier, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/AbilityScore``.
    ///
    /// - Parameter abilityScore: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ abilityScore: AbilityScore) {
        appendInterpolation(abilityScore, format: .abilityScore.attributed)
    }

    /// Appends a ``FifthEdition/AbilityScore``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - abilityScore: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ abilityScore: AbilityScore, format: AbilityScore.FormatStyle) {
        appendInterpolation(abilityScore, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/Passive``.
    ///
    /// - Parameter passive: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ passive: Passive) {
        appendInterpolation(passive, format: .passive.attributed)
    }

    /// Appends a ``FifthEdition/Passive``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - passive: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ passive: Passive, format: Passive.FormatStyle) {
        appendInterpolation(passive, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/Skill``.
    ///
    /// - Parameter skill: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ skill: Skill) {
        appendInterpolation(skill, format: .skill().attributed)
    }

    /// Appends a ``FifthEdition/Skill``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - skill: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ skill: Skill, format: Skill.FormatStyle) {
        appendInterpolation(skill, format: format.attributed)
    }

    // MARK: ChallengeRating

    /// Appends a formatted ``FifthEdition/ChallengeRating``.
    ///
    /// - Parameter challengeRating: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ challengeRating: ChallengeRating) {
        appendInterpolation(challengeRating, format: .challengeRating.attributed)
    }

    /// Appends a ``FifthEdition/ChallengeRating``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - challengeRating: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ challengeRating: ChallengeRating, format: ChallengeRating.FormatStyle) {
        appendInterpolation(challengeRating, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/ExperiencePoints``.
    ///
    /// - Parameter experiencePoints: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ experiencePoints: ExperiencePoints) {
        appendInterpolation(experiencePoints, format: .experiencePoints.attributed)
    }

    /// Appends a ``FifthEdition/ExperiencePoints``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - experiencePoints: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ experiencePoints: ExperiencePoints, format: ExperiencePoints.FormatStyle) {
        appendInterpolation(experiencePoints, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/ProficiencyBonus``.
    ///
    /// - Parameter proficiencyBonus: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ proficiencyBonus: ProficiencyBonus) {
        appendInterpolation(proficiencyBonus, format: .proficiencyBonus.attributed)
    }

    /// Appends a ``FifthEdition/ProficiencyBonus``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - proficiencyBonus: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ proficiencyBonus: ProficiencyBonus, format: ProficiencyBonus.FormatStyle) {
        appendInterpolation(proficiencyBonus, format: format.attributed)
    }

    // MARK: Sense

    /// Appends a formatted ``FifthEdition/Language``.
    ///
    /// - Parameter language: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ language: Language) {
        appendInterpolation(language, format: .language().attributed)
    }

    /// Appends a ``FifthEdition/Language``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - language: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ language: Language, format: Language.FormatStyle) {
        appendInterpolation(language, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/Sense``.
    ///
    /// - Parameter sense: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ sense: Sense) {
        appendInterpolation(sense, format: .sense().attributed)
    }

    /// Appends a ``FifthEdition/Sense``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - sense: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ sense: Sense, format: Sense.FormatStyle) {
        appendInterpolation(sense, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/Telepathy``.
    ///
    /// - Parameter telepathy: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ telepathy: Telepathy) {
        appendInterpolation(telepathy, format: .telepathy.attributed)
    }

    /// Appends a ``FifthEdition/Telepathy``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - telepathy: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ telepathy: Telepathy, format: Telepathy.FormatStyle) {
        appendInterpolation(telepathy, format: format.attributed)
    }

    // MARK: Resource

    /// Appends a formatted ``FifthEdition/Habitat``.
    ///
    /// - Parameter habitat: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ habitat: Habitat) {
        appendInterpolation(habitat, format: .habitat.attributed)
    }

    /// Appends a ``FifthEdition/Habitat``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - habitat: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ habitat: Habitat, format: Habitat.FormatStyle) {
        appendInterpolation(habitat, format: format.attributed)
    }

    /// Appends a formatted collection of ``FifthEdition/Habitat`` values.
    ///
    /// - Parameter habitat: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(_ habitat: C) where C.Element == Habitat {
        appendInterpolation(habitat, format: .habitats().attributed)
    }

    /// Appends a collection of ``FifthEdition/Habitat`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - habitat: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(_ habitat: C, format: Habitat.ListFormatStyle<C>)
        where C.Element == Habitat
    {
        appendInterpolation(habitat, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/Resource``.
    ///
    /// - Parameter resource: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ resource: Resource) {
        appendInterpolation(resource, format: .resource.attributed)
    }

    /// Appends a ``FifthEdition/Resource``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - resource: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ resource: Resource, format: Resource.FormatStyle) {
        appendInterpolation(resource, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/Treasure``.
    ///
    /// - Parameter treasure: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ treasure: Treasure) {
        appendInterpolation(treasure, format: .treasure.attributed)
    }

    /// Appends a ``FifthEdition/Treasure``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - treasure: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ treasure: Treasure, format: Treasure.FormatStyle) {
        appendInterpolation(treasure, format: format.attributed)
    }

    /// Appends a formatted collection of ``FifthEdition/Treasure`` values.
    ///
    /// - Parameter treasure: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(_ treasure: C) where C.Element == Treasure {
        appendInterpolation(treasure, format: .treasures().attributed)
    }

    /// Appends a collection of ``FifthEdition/Treasure`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - treasure: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(_ treasure: C, format: Treasure.ListFormatStyle<C>)
        where C.Element == Treasure
    {
        appendInterpolation(treasure, format: format.attributed)
    }

    // MARK: Stats

    /// Appends a formatted ``FifthEdition/ArmorClass``.
    ///
    /// - Parameter armorClass: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ armorClass: ArmorClass) {
        appendInterpolation(armorClass, format: .armorClass.attributed)
    }

    /// Appends a ``FifthEdition/ArmorClass``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - armorClass: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ armorClass: ArmorClass, format: ArmorClass.FormatStyle) {
        appendInterpolation(armorClass, format: format.attributed)
    }

    /// Appends a formatted sequence of ``FifthEdition/ArmorClass`` values.
    ///
    /// - Parameter armorClass: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<S: Sequence & Equatable>(_ armorClass: S) where S.Element == ArmorClass {
        appendInterpolation(armorClass, format: .armorClasses().attributed)
    }

    /// Appends a sequence of ``FifthEdition/ArmorClass`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - armorClass: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<S: Sequence & Equatable>(_ armorClass: S, format: ArmorClass.ListFormatStyle<S>)
        where S.Element == ArmorClass
    {
        appendInterpolation(armorClass, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/HitPoints``.
    ///
    /// - Parameter hitPoints: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ hitPoints: HitPoints) {
        appendInterpolation(hitPoints, format: .hitPoints.attributed)
    }

    /// Appends a ``FifthEdition/HitPoints``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - hitPoints: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ hitPoints: HitPoints, format: HitPoints.FormatStyle) {
        appendInterpolation(hitPoints, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/Movement``.
    ///
    /// - Parameter movement: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ movement: Movement) {
        appendInterpolation(movement, format: .movement().attributed)
    }

    /// Appends a ``FifthEdition/Movement``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - movement: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ movement: Movement, format: Movement.FormatStyle) {
        appendInterpolation(movement, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/Speed``.
    ///
    /// - Parameter speed: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ speed: Speed) {
        appendInterpolation(speed, format: .speed.attributed)
    }

    /// Appends a ``FifthEdition/Speed``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - speed: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ speed: Speed, format: Speed.FormatStyle) {
        appendInterpolation(speed, format: format.attributed)
    }

    // MARK: Susceptible

    /// Appends a formatted ``FifthEdition/Condition``.
    ///
    /// - Parameter condition: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ condition: Condition) {
        appendInterpolation(condition, format: .condition().attributed)
    }

    /// Appends a ``FifthEdition/Condition``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - condition: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ condition: Condition, format: Condition.FormatStyle) {
        appendInterpolation(condition, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/Damage``.
    ///
    /// - Parameter damage: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ damage: Damage) {
        appendInterpolation(damage, format: .damage().attributed)
    }

    /// Appends a ``FifthEdition/Damage``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - damage: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ damage: Damage, format: Damage.FormatStyle) {
        appendInterpolation(damage, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/Susceptible``.
    ///
    /// - Parameter susceptible: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ susceptible: Susceptible) {
        appendInterpolation(susceptible, format: .susceptible().attributed)
    }

    /// Appends a ``FifthEdition/Susceptible``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - susceptible: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ susceptible: Susceptible, format: Susceptible.FormatStyle) {
        appendInterpolation(susceptible, format: format.attributed)
    }

    /// Appends a formatted collection of ``FifthEdition/Susceptible`` values.
    ///
    /// - Parameter susceptible: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(_ susceptible: C) where C.Element == Susceptible {
        appendInterpolation(susceptible, format: .susceptibles().attributed)
    }

    /// Appends a collection of ``FifthEdition/Susceptible`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - susceptible: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(_ susceptible: C,
                                                                 format: Susceptible.ListFormatStyle<C>)
        where C.Element == Susceptible
    {
        appendInterpolation(susceptible, format: format.attributed)
    }

    // MARK: Tool

    /// Appends a formatted ``FifthEdition/Gear``.
    ///
    /// - Parameter gear: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ gear: Gear) {
        appendInterpolation(gear, format: .gear.attributed)
    }

    /// Appends a ``FifthEdition/Gear``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - gear: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ gear: Gear, format: Gear.FormatStyle) {
        appendInterpolation(gear, format: format.attributed)
    }

    /// Appends a formatted collection of ``FifthEdition/Gear`` values.
    ///
    /// - Parameter gear: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(_ gear: C) where C.Element == Gear {
        appendInterpolation(gear, format: .gears().attributed)
    }

    /// Appends a collection of ``FifthEdition/Gear`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - gear: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(_ gear: C, format: Gear.ListFormatStyle<C>)
        where C.Element == Gear
    {
        appendInterpolation(gear, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/Tool``.
    ///
    /// - Parameter tool: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ tool: Tool) {
        appendInterpolation(tool, format: .tool().attributed)
    }

    /// Appends a ``FifthEdition/Tool``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - tool: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ tool: Tool, format: Tool.FormatStyle) {
        appendInterpolation(tool, format: format.attributed)
    }

    // MARK: Type

    /// Appends a formatted ``FifthEdition/Alignment``.
    ///
    /// - Parameter alignment: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ alignment: FifthEdition.Alignment) {
        appendInterpolation(alignment, format: .alignment().attributed)
    }

    /// Appends a ``FifthEdition/Alignment``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - alignment: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ alignment: FifthEdition.Alignment,
                                      format: FifthEdition.Alignment.FormatStyle)
    {
        appendInterpolation(alignment, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/CreatureType``.
    ///
    /// - Parameter creatureType: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ creatureType: CreatureType) {
        appendInterpolation(creatureType, format: .creatureType().attributed)
    }

    /// Appends a ``FifthEdition/CreatureType``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - creatureType: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ creatureType: CreatureType, format: CreatureType.FormatStyle) {
        appendInterpolation(creatureType, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/SidekickType``.
    ///
    /// - Parameter sidekickType: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ sidekickType: SidekickType) {
        appendInterpolation(sidekickType, format: .sidekickType().attributed)
    }

    /// Appends a ``FifthEdition/SidekickType``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - sidekickType: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ sidekickType: SidekickType, format: SidekickType.FormatStyle) {
        appendInterpolation(sidekickType, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/Size``.
    ///
    /// - Parameter size: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ size: Size) {
        appendInterpolation(size, format: .size().attributed)
    }

    /// Appends a ``FifthEdition/Size``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - size: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ size: Size, format: Size.FormatStyle) {
        appendInterpolation(size, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/Tag``.
    ///
    /// - Parameter tag: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ tag: Tag) {
        appendInterpolation(tag, format: .tag().attributed)
    }

    /// Appends a ``FifthEdition/Tag``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - tag: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ tag: Tag, format: Tag.FormatStyle) {
        appendInterpolation(tag, format: format.attributed)
    }

    /// Appends a formatted collection of ``FifthEdition/Tag`` values.
    ///
    /// - Parameter tags: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(_ tags: C) where C.Element == Tag {
        appendInterpolation(tags, format: .tags().attributed)
    }

    /// Appends a collection of ``FifthEdition/Tag`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - tags: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(_ tags: C, format: Tag.ListFormatStyle<C>)
        where C.Element == Tag
    {
        appendInterpolation(tags, format: format.attributed)
    }
}

#Preview {
    ScrollView {
        VStack(alignment: .leading) {
            Text(verbatim: "Ability")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Ability.charisma)")
            Text("\(.charisma, format: .ability(case: .lowercased))")
            Text("\(.charisma, format: .ability(width: .short))")
            Text("\(.charisma, format: .ability(case: .uppercased))")
            Text("\(.charisma, format: .ability(case: .uppercased, width: .short))")

            Text(verbatim: "AbilityModifier")
                .font(.headline)
                .padding(.top, 8)
            Text("\(AbilityModifier.modifier(4))")
            Text("\(AbilityModifier.modifier(0))")
            Text("\(AbilityModifier.modifier(-1))")

            Text(verbatim: "AbilityScore")
                .font(.headline)
                .padding(.top, 8)
            Text("\(AbilityScore.score(15))")

            Text(verbatim: "Passive")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Passive.passive(13))")

            Text(verbatim: "Skill")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Skill.sleightOfHand)")
            Text("\(.sleightOfHand, format: .skill(case: .lowercased))")

            Divider()

            Text(verbatim: "ChallengeRating")
                .font(.headline)
                .padding(.top, 8)
            Text("\(ChallengeRating.cr(0))")
            Text("\(ChallengeRating.cr(1 / 2))")
            Text("\(ChallengeRating.cr(5))")

            Text(verbatim: "ExperiencePoints")
                .font(.headline)
                .padding(.top, 8)
            Text("\(ExperiencePoints.xp(13000))")

            Text(verbatim: "ProficiencyBonus")
                .font(.headline)
                .padding(.top, 8)
            Text("\(ProficiencyBonus.bonus(6))")

            Divider()

            Text(verbatim: "Language")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Language.thievesCant)")
            Text("\(.thievesCant, format: .language(case: .lowercased))")

            Text(verbatim: "Sense")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Sense.blindsight)")
            Text("\(.blindsight, format: .sense(case: .lowercased))")

            Text(verbatim: "Telepathy")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Telepathy.telepathy(range: 60))")
            Text("\(Telepathy.telepathy(range: 120, note: "(only with its summoner)"))")

            Divider()

            Text(verbatim: "Habitat")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Habitat.desert)")

            let habitat: Set<Habitat> = [.underdark, .planarAir]
            Text("\(habitat)")

            Text(verbatim: "Resource")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Resource.resource("4d6 + 10"))")
            Text("\(Resource.value(2, formula: "coin toss"))")

            Text(verbatim: "Treasure")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Treasure.arcana)")

            let treasure: Set<Treasure> = [.arcana, .relics]
            Text("\(treasure)")

            Divider()

            Text(verbatim: "ArmorClass")
                .font(.headline)
                .padding(.top, 8)
            Text("\(ArmorClass.ac(12))")
            Text("\(ArmorClass.ac(12, from: ["natural armor"]))")
            Text("\(ArmorClass.ac(12, condition: "in bear form"))")
            Text("\(ArmorClass.ac(15, from: ["{@item leather armor|XPHB}"], condition: "with {@b {@spell haste}}"))")

            let armorClass: [ArmorClass] = [
                .ac(12, from: ["natural armor"]),
                .ac(14, condition: "in dim light", inParens: true),
            ]
            Text("\(armorClass)")

            Text(verbatim: "HitPoints")
                .font(.headline)
                .padding(.top, 8)
            Text("\(HitPoints.hp(Dice(.d6, count: 4, modifier: 10)))")

            Text(verbatim: "Movement")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Movement.fly)")
            Text("\(.fly, format: .movement(case: .lowercased))")

            Text(verbatim: "Speed")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Speed.speed(30))")
            Text("\(Speed.speed(40, condition: "(in bear form)"))")
            Text("\(Speed.speed(60, condition: "(with {@i {@spell haste|XPHB}})"))")
            Text("\(Speed.walkingSpeed)")

            Divider()

            Text(verbatim: "Condition")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Condition.blinded)")
            Text("\(.blinded, format: .condition(case: .lowercased))")

            Text(verbatim: "Damage")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Damage.necrotic)")
            Text("\(.necrotic, format: .damage(case: .lowercased))")

            Text(verbatim: "Susceptible")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Susceptible.susceptible([.condition(.blinded)]))")
            Text("\(.susceptible([.condition(.blinded)]), format: .susceptible(case: .lowercased))")

            let susceptible = Susceptible.susceptible(
                [
                    .damage(.bludgeoning),
                    .damage(.piercing),
                    .damage(.slashing),
                ],
                note: "from nonmagical weapons that aren't silvered",
                isConditional: true,
            )
            Text("\(susceptible)")
            Text("\(susceptible, format: .susceptible(case: .lowercased))")

            let susceptibles: Set<Susceptible> = [
                .damage(.cold),
                .damage(.fire),
                susceptible,
            ]
            Text("\(susceptibles)")
            Text("\(susceptibles, format: .susceptibles(case: .lowercased))")

            Divider()

            Text(verbatim: "Gear")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Gear(name: "Manacles", source: "XPHB"))")
            Text("\(Gear(name: "Dagger", source: "XPHB", quantity: 2))")

            let gear: Set<Gear> = [
                Gear(name: "Dagger", source: "XPHB", quantity: 2),
                Gear(name: "Longsword", source: "XPHB"),
                Gear(name: "Shortbow", source: "XPHB"),
            ]
            Text("\(gear)")

            Text(verbatim: "Tool")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Tool.brewersSupplies)")
            // FIXME: keep item?
//            Text("\(Tool.item(name: "Manacles", source: "XPHB"))")

            Divider()

            Text(verbatim: "Alignment")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Alignment.chaoticGood)")
            Text("\(Alignment.chaoticGood, format: .alignment(case: .lowercased))")

            Text(verbatim: "CreatureType")
                .font(.headline)
                .padding(.top, 8)
            Text("\(CreatureType.monstrosity)")
            Text("\(.monstrosity, format: .creatureType(case: .lowercased))")
            Text("\(.monstrosity, format: .creatureType(form: .plural))")
            Text("\(.monstrosity, format: .creatureType(case: .lowercased, form: .plural))")

            Text(verbatim: "SidekickType")
                .font(.headline)
                .padding(.top, 8)
            Text("\(SidekickType.spellcaster)")
            Text("\(SidekickType.spellcaster, format: .sidekickType(case: .lowercased))")

            Text(verbatim: "Size")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Size.medium)")
            Text("\(.medium, format: .size(case: .lowercased))")

            Text(verbatim: "Tag")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Tag("human"))")
            Text("\(Tag("human"), format: .tag(case: .lowercased))")

            Text("\(Tag("human", prefix: "chondathan"))")
            Text("\(Tag("human", prefix: "chondathan"), format: .tag(case: .lowercased))")

            let tags: Set<Tag> = [
                Tag("dragon", prefix: "chromatic", isHidden: true),
                Tag("shapechanger"),
            ]
            Text("\(tags)")
            Text("\(tags, format: .tags(case: .lowercased))")
        }
    }
    .padding()
}
