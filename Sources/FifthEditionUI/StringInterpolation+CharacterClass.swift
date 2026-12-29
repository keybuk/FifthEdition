//
//  StringInterpolation+CharacterClass.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: Ability

    /// Appends a formatted collection of `Ability` values.
    ///
    /// - Parameters:
    ///   - abilities: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ abilities: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Ability
    {
        appendInterpolation(abilities, format: .abilities(), style: style, locale: locale)
    }

    /// Appends a collection of `Ability` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - abilities: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ abilities: C,
        format: Ability.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Ability
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(abilities)))
    }

    // MARK: CharacterClass.Requirements

    /// Appends a formatted `CharacterClass.Requirements`.
    ///
    /// - Parameters:
    ///   - classRequirements: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ classRequirements: CharacterClass.Requirements,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(classRequirements, format: .classRequirements, style: style, locale: locale)
    }

    /// Appends a `CharacterClass.Requirements`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - classRequirements: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ classRequirements: CharacterClass.Requirements,
        format: CharacterClass.Requirements.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(classRequirements)))
    }

    // MARK: CharacterClass.StartingProficiencies.ArmorTraining

    /// Appends a formatted collection of `CharacterClass.StartingProficiencies.ArmorTraining` values.
    ///
    /// - Parameters:
    ///   - armorTraining: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ armorTraining: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == CharacterClass.StartingProficiencies.ArmorTraining
    {
        appendInterpolation(armorTraining, format: .armorTraining(), style: style, locale: locale)
    }

    /// Appends a collection of `CharacterClass.StartingProficiencies.ArmorTraining` values, formatted using the
    /// specified style.
    ///
    /// - Parameters:
    ///   - armorTraining: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ armorTraining: C,
        format: CharacterClass.StartingProficiencies.ArmorTraining.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == CharacterClass.StartingProficiencies.ArmorTraining
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(armorTraining)))
    }

    // MARK: CharacterClass.StartingProficiencies.WeaponTraining

    /// Appends a formatted collection of `CharacterClass.StartingProficiencies.WeaponTraining` values.
    ///
    /// - Parameters:
    ///   - weaponTraining: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ weaponTraining: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == CharacterClass.StartingProficiencies.WeaponTraining
    {
        appendInterpolation(weaponTraining, format: .weaponTraining(), style: style, locale: locale)
    }

    /// Appends a collection of `CharacterClass.StartingProficiencies.WeaponTraining` values, formatted using the
    /// specified style.
    ///
    /// - Parameters:
    ///   - weaponTraining: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ weaponTraining: C,
        format: CharacterClass.StartingProficiencies.WeaponTraining.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == CharacterClass.StartingProficiencies.WeaponTraining
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(weaponTraining)))
    }

    // MARK: Primary Abilities

    /// Appends a formatted list of the primary abilities of a class.
    ///
    /// - Parameters:
    ///   - primaryAbility: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ primaryAbility: [Set<Ability>],
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(primaryAbility, format: .primaryAbility, style: style, locale: locale)
    }

    /// Appends a list of the primary abilities of a class, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - primaryAbility: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ primaryAbility: [Set<Ability>],
        format: PrimaryAbilityFormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(primaryAbility)))
    }

    // MARK: Proficiencies<Skill>

    /// Appends a formatted list of `Proficiencies<Skill>`.
    ///
    /// - Parameters:
    ///   - skillProficiencies: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ skillProficiencies: [Proficiencies<Skill>],
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(skillProficiencies, format: .skillProficiencies(), style: style, locale: locale)
    }

    /// Appends a list of `Proficiencies<Skill>`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - skillProficiencies: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ skillProficiencies: [Proficiencies<Skill>],
        format: SkillProficienciesFormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(skillProficiencies)))
    }

    // MARK: Tool Proficiencies

    /// Appends a list of the tools that a class gives proficiency with, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - toolProficiencies: Values to format, which may contain inline markup.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ toolProficiencies: [String],
        format: ToolProficienciesFormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(toolProficiencies)))
    }
}
