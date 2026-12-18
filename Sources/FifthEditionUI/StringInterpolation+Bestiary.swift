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
    /// - Parameters:
    ///   - ability: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ ability: Ability,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(ability, format: .ability(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Ability``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - ability: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ ability: Ability,
        format: Ability.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(ability)))
    }

    /// Appends a formatted ``FifthEdition/AbilityModifier``.
    ///
    /// - Parameters:
    ///   - abilityModifier: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ abilityModifier: AbilityModifier,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(abilityModifier, format: .abilityModifier, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/AbilityModifier``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - abilityModifier: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ abilityModifier: AbilityModifier,
        format: AbilityModifier.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(abilityModifier)))
    }

    /// Appends a formatted ``FifthEdition/AbilityScore``.
    ///
    /// - Parameters:
    ///   - abilityScore: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ abilityScore: AbilityScore,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(abilityScore, format: .abilityScore, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/AbilityScore``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - abilityScore: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ abilityScore: AbilityScore,
        format: AbilityScore.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(abilityScore)))
    }

    /// Appends a formatted ``FifthEdition/Passive``.
    ///
    /// - Parameters:
    ///   - passive: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ passive: Passive,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(passive, format: .passive, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Passive``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - passive: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ passive: Passive,
        format: Passive.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(passive)))
    }

    /// Appends a formatted ``FifthEdition/Skill``.
    ///
    /// - Parameters:
    ///   - skill: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ skill: Skill, style: any MarkupStyle, locale: Locale = .autoupdatingCurrent) {
        appendInterpolation(skill, format: .skill(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Skill``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - skill: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ skill: Skill,
        format: Skill.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(skill)))
    }

    // MARK: ChallengeRating

    /// Appends a formatted ``FifthEdition/ChallengeRating``.
    ///
    /// - Parameters:
    ///   - challengeRating: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ challengeRating: ChallengeRating,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(challengeRating, format: .challengeRating, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/ChallengeRating``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - challengeRating: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ challengeRating: ChallengeRating,
        format: ChallengeRating.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(challengeRating)))
    }

    /// Appends a formatted ``FifthEdition/ExperiencePoints``.
    ///
    /// - Parameters:
    ///   - experiencePoints: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ experiencePoints: ExperiencePoints,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(experiencePoints, format: .experiencePoints, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/ExperiencePoints``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - experiencePoints: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ experiencePoints: ExperiencePoints,
        format: ExperiencePoints.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(experiencePoints)))
    }

    /// Appends a formatted ``FifthEdition/ProficiencyBonus``.
    ///
    /// - Parameters:
    ///   - proficiencyBonus: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ proficiencyBonus: ProficiencyBonus,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(proficiencyBonus, format: .proficiencyBonus, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/ProficiencyBonus``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - proficiencyBonus: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ proficiencyBonus: ProficiencyBonus,
        format: ProficiencyBonus.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(proficiencyBonus)))
    }

    // MARK: Sense

    /// Appends a formatted ``FifthEdition/Language``.
    ///
    /// - Parameters:
    ///   - language: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ language: Language,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(language, format: .language(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Language``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - language: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ language: Language,
        format: Language.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(language)))
    }

    /// Appends a formatted ``FifthEdition/Sense``.
    ///
    /// - Parameters:
    ///   - sense: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ sense: Sense, style: any MarkupStyle, locale: Locale = .autoupdatingCurrent) {
        appendInterpolation(sense, format: .sense(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Sense``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - sense: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ sense: Sense,
        format: Sense.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(sense)))
    }

    /// Appends a formatted ``FifthEdition/Telepathy``.
    ///
    /// - Parameters:
    ///   - telepathy: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ telepathy: Telepathy,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(telepathy, format: .telepathy, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Telepathy``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - telepathy: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ telepathy: Telepathy,
        format: Telepathy.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(telepathy)))
    }

    // MARK: Resource

    /// Appends a formatted ``FifthEdition/Habitat``.
    ///
    /// - Parameters:
    ///   - habitat: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ habitat: Habitat,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(habitat, format: .habitat, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Habitat``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - habitat: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ habitat: Habitat,
        format: Habitat.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(habitat)))
    }

    /// Appends a formatted collection of ``FifthEdition/Habitat`` values.
    ///
    /// - Parameters:
    ///   - habitat: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ habitat: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Habitat
    {
        appendInterpolation(habitat, format: .habitats(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/Habitat`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - habitat: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ habitat: C,
        format: Habitat.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Habitat
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(habitat)))
    }

    /// Appends a formatted ``FifthEdition/Resource``.
    ///
    /// - Parameters:
    ///   - resource: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ resource: Resource,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(resource, format: .resource, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Resource``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - resource: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ resource: Resource,
        format: Resource.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(resource)))
    }

    /// Appends a formatted ``FifthEdition/Treasure``.
    ///
    /// - Parameters:
    ///   - treasure: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ treasure: Treasure,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(treasure, format: .treasure, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Treasure``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - treasure: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ treasure: Treasure,
        format: Treasure.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(treasure)))
    }

    /// Appends a formatted collection of ``FifthEdition/Treasure`` values.
    ///
    /// - Parameters:
    ///   - treasure: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ treasure: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Treasure
    {
        appendInterpolation(treasure, format: .treasures(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/Treasure`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - treasure: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ treasure: C,
        format: Treasure.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Treasure
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(treasure)))
    }

    // MARK: Stats

    /// Appends a formatted ``FifthEdition/ArmorClass``.
    ///
    /// - Parameters:
    ///   - armorClass: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ armorClass: ArmorClass,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(armorClass, format: .armorClass, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/ArmorClass``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - armorClass: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ armorClass: ArmorClass,
        format: ArmorClass.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(armorClass)))
    }

    /// Appends a formatted sequence of ``FifthEdition/ArmorClass`` values.
    ///
    /// - Parameters:
    ///   - armorClass: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<S: Sequence & Equatable>(
        _ armorClass: S,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where S.Element == ArmorClass
    {
        appendInterpolation(armorClass, format: .armorClasses(), style: style, locale: locale)
    }

    /// Appends a sequence of ``FifthEdition/ArmorClass`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - armorClass: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<S: Sequence & Equatable>(
        _ armorClass: S,
        format: ArmorClass.ListFormatStyle<S>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where S.Element == ArmorClass
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(armorClass)))
    }

    /// Appends a formatted ``FifthEdition/HitPoints``.
    ///
    /// - Parameters:
    ///   - hitPoints: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ hitPoints: HitPoints,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(hitPoints, format: .hitPoints, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/HitPoints``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - hitPoints: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ hitPoints: HitPoints,
        format: HitPoints.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(hitPoints)))
    }

    /// Appends a formatted ``FifthEdition/Movement``.
    ///
    /// - Parameters:
    ///   - movement: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ movement: Movement,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(movement, format: .movement(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Movement``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - movement: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ movement: Movement,
        format: Movement.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(movement)))
    }

    /// Appends a formatted ``FifthEdition/Speed``.
    ///
    /// - Parameters:
    ///   - speed: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ speed: Speed, style: any MarkupStyle, locale: Locale = .autoupdatingCurrent) {
        appendInterpolation(speed, format: .speed, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Speed``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - speed: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ speed: Speed,
        format: Speed.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(speed)))
    }

    // MARK: Susceptible

    /// Appends a formatted ``FifthEdition/Condition``.
    ///
    /// - Parameters:
    ///   - condition: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ condition: Condition,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(condition, format: .condition(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Condition``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - condition: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ condition: Condition,
        format: Condition.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(condition)))
    }

    /// Appends a formatted ``FifthEdition/Damage``.
    ///
    /// - Parameters:
    ///   - damage: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ damage: Damage, style: any MarkupStyle, locale: Locale = .autoupdatingCurrent) {
        appendInterpolation(damage, format: .damage(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Damage``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - damage: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ damage: Damage,
        format: Damage.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(damage)))
    }

    /// Appends a formatted ``FifthEdition/Susceptible``.
    ///
    /// - Parameters:
    ///   - susceptible: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ susceptible: Susceptible,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(susceptible, format: .susceptible(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Susceptible``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - susceptible: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ susceptible: Susceptible,
        format: Susceptible.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(susceptible)))
    }

    /// Appends a formatted collection of ``FifthEdition/Susceptible`` values.
    ///
    /// - Parameters:
    ///   - susceptible: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ susceptible: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Susceptible
    {
        appendInterpolation(susceptible, format: .susceptibles(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/Susceptible`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - susceptible: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(_ susceptible: C,
                                                                 format: Susceptible.ListFormatStyle<C>,
                                                                 style: any MarkupStyle,
                                                                 locale: Locale = .autoupdatingCurrent)
        where C.Element == Susceptible
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(susceptible)))
    }

    // MARK: Tool

    /// Appends a formatted ``FifthEdition/Gear``.
    ///
    /// - Parameters:
    ///   - gear: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ gear: Gear, style: any MarkupStyle, locale: Locale = .autoupdatingCurrent) {
        appendInterpolation(gear, format: .gear, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Gear``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - gear: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ gear: Gear,
        format: Gear.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(gear)))
    }

    /// Appends a formatted collection of ``FifthEdition/Gear`` values.
    ///
    /// - Parameters:
    ///   - gear: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ gear: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Gear
    {
        appendInterpolation(gear, format: .gears(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/Gear`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - gear: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ gear: C,
        format: Gear.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Gear
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(gear)))
    }

    /// Appends a formatted ``FifthEdition/Tool``.
    ///
    /// - Parameters:
    ///   - tool: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ tool: Tool, style: any MarkupStyle, locale: Locale = .autoupdatingCurrent) {
        appendInterpolation(tool, format: .tool(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Tool``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - tool: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ tool: Tool,
        format: Tool.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(tool)))
    }

    // MARK: Type

    /// Appends a formatted ``FifthEdition/Alignment``.
    ///
    /// - Parameters:
    ///   - alignment: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ alignment: FifthEdition.Alignment,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(alignment, format: .alignment(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Alignment``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - alignment: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ alignment: FifthEdition.Alignment,
                                      format: FifthEdition.Alignment.FormatStyle,
                                      style: any MarkupStyle,
                                      locale: Locale = .autoupdatingCurrent)
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(alignment)))
    }

    /// Appends a formatted ``FifthEdition/CreatureType``.
    ///
    /// - Parameters:
    ///   - creatureType: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ creatureType: CreatureType,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(creatureType, format: .creatureType(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/CreatureType``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - creatureType: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ creatureType: CreatureType,
        format: CreatureType.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(creatureType)))
    }

    /// Appends a formatted ``FifthEdition/SidekickType``.
    ///
    /// - Parameters:
    ///   - sidekickType: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ sidekickType: SidekickType,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(sidekickType, format: .sidekickType(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/SidekickType``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - sidekickType: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ sidekickType: SidekickType,
        format: SidekickType.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(sidekickType)))
    }

    /// Appends a formatted ``FifthEdition/Size``.
    ///
    /// - Parameters:
    ///   - size: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ size: Size, style: any MarkupStyle, locale: Locale = .autoupdatingCurrent) {
        appendInterpolation(size, format: .size(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Size``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - size: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ size: Size,
        format: Size.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(size)))
    }

    /// Appends a formatted ``FifthEdition/Tag``.
    ///
    /// - Parameters:
    ///   - tag: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ tag: Tag, style: any MarkupStyle, locale: Locale = .autoupdatingCurrent) {
        appendInterpolation(tag, format: .tag(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Tag``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - tag: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ tag: Tag,
        format: Tag.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(tag)))
    }

    /// Appends a formatted collection of ``FifthEdition/Tag`` values.
    ///
    /// - Parameters:
    ///   - tags: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ tags: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Tag
    {
        appendInterpolation(tags, format: .tags(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/Tag`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - tags: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ tags: C,
        format: Tag.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Tag
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(tags)))
    }
}

#Preview {
    ScrollView {
        VStack(alignment: .leading) {
            Text(verbatim: "Ability")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Ability.charisma, style: .default)")
            Text("\(.charisma, format: .ability(case: .lowercased), style: .default)")
            Text("\(.charisma, format: .ability(width: .short), style: .default)")
            Text("\(.charisma, format: .ability(case: .uppercased), style: .default)")
            Text("\(.charisma, format: .ability(case: .uppercased, width: .short), style: .default)")

            Text(verbatim: "AbilityModifier")
                .font(.headline)
                .padding(.top, 8)
            Text("\(AbilityModifier.modifier(4), style: .default)")
            Text("\(AbilityModifier.modifier(0), style: .default)")
            Text("\(AbilityModifier.modifier(-1), style: .default)")

            Text(verbatim: "AbilityScore")
                .font(.headline)
                .padding(.top, 8)
            Text("\(AbilityScore.score(15), style: .default)")

            Text(verbatim: "Passive")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Passive.passive(13), style: .default)")

            Text(verbatim: "Skill")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Skill.sleightOfHand, style: .default)")
            Text("\(.sleightOfHand, format: .skill(case: .lowercased), style: .default)")

            Divider()

            Text(verbatim: "ChallengeRating")
                .font(.headline)
                .padding(.top, 8)
            Text("\(ChallengeRating.cr(0), style: .default)")
            Text("\(ChallengeRating.cr(1 / 2), style: .default)")
            Text("\(ChallengeRating.cr(5), style: .default)")

            Text(verbatim: "ExperiencePoints")
                .font(.headline)
                .padding(.top, 8)
            Text("\(ExperiencePoints.xp(13000), style: .default)")

            Text(verbatim: "ProficiencyBonus")
                .font(.headline)
                .padding(.top, 8)
            Text("\(ProficiencyBonus.bonus(6), style: .default)")

            Divider()

            Text(verbatim: "Language")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Language.thievesCant, style: .default)")
            Text("\(.thievesCant, format: .language(case: .lowercased), style: .default)")

            Text(verbatim: "Sense")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Sense.blindsight, style: .default)")
            Text("\(.blindsight, format: .sense(case: .lowercased), style: .default)")

            Text(verbatim: "Telepathy")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Telepathy.telepathy(range: 60), style: .default)")
            Text("\(Telepathy.telepathy(range: 120, note: "(only with its summoner)"), style: .default)")

            Divider()

            Text(verbatim: "Habitat")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Habitat.desert, style: .default)")

            let habitat: Set<Habitat> = [.underdark, .planarAir]
            Text("\(habitat, style: .default)")

            Text(verbatim: "Resource")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Resource.resource("4d6 + 10"), style: .default)")
            Text("\(Resource.value(2, formula: "coin toss"), style: .default)")

            Text(verbatim: "Treasure")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Treasure.arcana, style: .default)")

            let treasure: Set<Treasure> = [.arcana, .relics]
            Text("\(treasure, style: .default)")

            Divider()

            Text(verbatim: "ArmorClass")
                .font(.headline)
                .padding(.top, 8)
            Text("\(ArmorClass.ac(12), style: .default)")
            Text("\(ArmorClass.ac(12, from: ["natural armor"]), style: .default)")
            Text("\(ArmorClass.ac(12, condition: "in bear form"), style: .default)")
            Text(
                "\(ArmorClass.ac(15, from: ["{@item leather armor|XPHB}"], condition: "with {@b {@spell haste}}"), style: .default)",
            )

            let armorClass: [ArmorClass] = [
                .ac(12, from: ["natural armor"]),
                .ac(14, condition: "in dim light", inParens: true),
            ]
            Text("\(armorClass, style: .default)")

            Text(verbatim: "HitPoints")
                .font(.headline)
                .padding(.top, 8)
            Text("\(HitPoints.hp(Dice(.d6, count: 4, modifier: 10)), style: .default)")

            Text(verbatim: "Movement")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Movement.fly, style: .default)")
            Text("\(.fly, format: .movement(case: .lowercased), style: .default)")

            Text(verbatim: "Speed")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Speed.speed(30), style: .default)")
            Text("\(Speed.speed(40, condition: "(in bear form)"), style: .default)")
            Text("\(Speed.speed(60, condition: "(with {@i {@spell haste|XPHB}})"), style: .default)")
            Text("\(Speed.walkingSpeed, style: .default)")

            Divider()

            Text(verbatim: "Condition")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Condition.blinded, style: .default)")
            Text("\(.blinded, format: .condition(case: .lowercased), style: .default)")

            Text(verbatim: "Damage")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Damage.necrotic, style: .default)")
            Text("\(.necrotic, format: .damage(case: .lowercased), style: .default)")

            Text(verbatim: "Susceptible")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Susceptible.susceptible([.condition(.blinded)]), style: .default)")
            Text("\(.susceptible([.condition(.blinded)]), format: .susceptible(case: .lowercased), style: .default)")

            let susceptible = Susceptible.susceptible(
                [
                    .damage(.bludgeoning),
                    .damage(.piercing),
                    .damage(.slashing),
                ],
                note: "from nonmagical weapons that aren't silvered",
                isConditional: true,
            )
            Text("\(susceptible, style: .default)")
            Text("\(susceptible, format: .susceptible(case: .lowercased), style: .default)")

            let susceptibles: Set<Susceptible> = [
                .damage(.cold),
                .damage(.fire),
                susceptible,
            ]
            Text("\(susceptibles, style: .default)")
            Text("\(susceptibles, format: .susceptibles(case: .lowercased), style: .default)")

            Divider()

            Text(verbatim: "Gear")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Gear(name: "Manacles", source: "XPHB"), style: .default)")
            Text("\(Gear(name: "Dagger", source: "XPHB", quantity: 2), style: .default)")

            let gear: Set<Gear> = [
                Gear(name: "Dagger", source: "XPHB", quantity: 2),
                Gear(name: "Longsword", source: "XPHB"),
                Gear(name: "Shortbow", source: "XPHB"),
            ]
            Text("\(gear, style: .default)")

            Text(verbatim: "Tool")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Tool.brewersSupplies, style: .default)")
            // FIXME: keep item?
//            Text("\(Tool.item(name: "Manacles", source: "XPHB"))")

            Divider()

            Text(verbatim: "Alignment")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Alignment.chaoticGood, style: .default)")
            Text("\(Alignment.chaoticGood, format: .alignment(case: .lowercased), style: .default)")

            Text(verbatim: "CreatureType")
                .font(.headline)
                .padding(.top, 8)
            Text("\(CreatureType.monstrosity, style: .default)")
            Text("\(.monstrosity, format: .creatureType(case: .lowercased), style: .default)")
            Text("\(.monstrosity, format: .creatureType(form: .plural), style: .default)")
            Text("\(.monstrosity, format: .creatureType(case: .lowercased, form: .plural), style: .default)")

            Text(verbatim: "SidekickType")
                .font(.headline)
                .padding(.top, 8)
            Text("\(SidekickType.spellcaster, style: .default)")
            Text("\(SidekickType.spellcaster, format: .sidekickType(case: .lowercased), style: .default)")

            Text(verbatim: "Size")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Size.medium, style: .default)")
            Text("\(.medium, format: .size(case: .lowercased), style: .default)")

            Text(verbatim: "Tag")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Tag("human"), style: .default)")
            Text("\(Tag("human"), format: .tag(case: .lowercased), style: .default)")

            Text("\(Tag("human", prefix: "chondathan"), style: .default)")
            Text("\(Tag("human", prefix: "chondathan"), format: .tag(case: .lowercased), style: .default)")

            let tags: Set<Tag> = [
                Tag("dragon", prefix: "chromatic", isHidden: true),
                Tag("shapechanger"),
            ]
            Text("\(tags, style: .default)")
            Text("\(tags, format: .tags(case: .lowercased), style: .default)")
        }
    }
    .padding()
}
