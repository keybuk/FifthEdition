//
//  StringInterpolation+Spell.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: Component

    /// Appends a formatted ``FifthEdition/Spell/Component``.
    ///
    /// - Parameters:
    ///   - component: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ component: Spell.Component,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(component, format: .spellComponent, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Spell/Component``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - component: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ component: Spell.Component,
        format: Spell.Component.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(component)))
    }

    /// Appends a formatted collection of ``FifthEdition/Spell/Component`` values.
    ///
    /// - Parameters:
    ///   - components: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ components: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Spell.Component
    {
        appendInterpolation(components, format: .spellComponents(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/Spell/Component`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - components: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ components: C,
        format: Spell.Component.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Spell.Component
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(components)))
    }

    // MARK: SpellLevel

    /// Appends a spell level, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - spellLevel: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ spellLevel: Int,
        format: SpellLevelFormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(spellLevel)))
    }

    // MARK: SpellSchool

    /// Appends a formatted ``FifthEdition/SpellSchool``.
    ///
    /// - Parameters:
    ///   - spellSchool: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ spellSchool: SpellSchool,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(spellSchool, format: .spellSchool(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/SpellSchool``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - spellSchool: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ spellSchool: SpellSchool,
        format: SpellSchool.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(spellSchool)))
    }

    // MARK: Subschool

    /// Appends a formatted collection of ``FifthEdition/SpellSchool/Subschool`` values.
    ///
    /// - Parameters:
    ///   - subschools: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ subschools: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == SpellSchool.Subschool
    {
        appendInterpolation(subschools, format: .spellSubschools(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/SpellSchool/Subschool`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - subschools: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ subschools: C,
        format: SpellSchool.Subschool.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == SpellSchool.Subschool
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(subschools)))
    }
}
