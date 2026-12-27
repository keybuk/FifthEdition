//
//  StringInterpolation+Content.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: AbilityScoreIncrease

    /// Appends a formatted `AbilityScoreIncrease`.
    ///
    /// - Parameters:
    ///   - abilityScoreIncrease: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ abilityScoreIncrease: AbilityScoreIncrease,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(abilityScoreIncrease, format: .abilityScoreIncrease(), style: style, locale: locale)
    }

    /// Appends a `AbilityScoreIncrease`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - abilityScoreIncrease: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ abilityScoreIncrease: AbilityScoreIncrease,
        format: AbilityScoreIncrease.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(abilityScoreIncrease)))
    }

    /// Appends a formatted collection of `AbilityScoreIncrease` values.
    ///
    /// - Parameters:
    ///   - abilityScoreIncreases: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ abilityScoreIncreases: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == AbilityScoreIncrease
    {
        appendInterpolation(abilityScoreIncreases, format: .abilityScoreIncreases(), style: style, locale: locale)
    }

    /// Appends a collection of `AbilityScoreIncrease` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - abilityScoreIncreases: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ abilityScoreIncreases: C,
        format: AbilityScoreIncrease.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == AbilityScoreIncrease
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(abilityScoreIncreases)))
    }

    // MARK: Cost

    /// Appends a formatted `Cost`.
    ///
    /// - Parameters:
    ///   - cost: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ cost: Cost,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(cost, format: .cost(), style: style, locale: locale)
    }

    /// Appends a `Cost`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - cost: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ cost: Cost,
        format: Cost.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(cost)))
    }

    // MARK: FeatCategory

    /// Appends a formatted `FeatCategory`.
    ///
    /// - Parameters:
    ///   - featCategory: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ featCategory: FeatCategory,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(featCategory, format: .featCategory(), style: style, locale: locale)
    }

    /// Appends a `FeatCategory`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - featCategory: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ featCategory: FeatCategory,
        format: FeatCategory.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(featCategory)))
    }

    // MARK: Prerequisite

    /// Appends a formatted `Prerequisite`.
    ///
    /// - Parameters:
    ///   - prerequisite: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ prerequisite: Prerequisite,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(prerequisite, format: .prerequisite(), style: style, locale: locale)
    }

    /// Appends a `Prerequisite`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - prerequisite: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ prerequisite: Prerequisite,
        format: Prerequisite.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(prerequisite)))
    }

    /// Appends a formatted collection of `Prerequisite` values.
    ///
    /// - Parameters:
    ///   - prerequisites: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ prerequisites: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Prerequisite
    {
        appendInterpolation(prerequisites, format: .prerequisites(), style: style, locale: locale)
    }

    /// Appends a collection of `Prerequisite` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - prerequisites: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ prerequisites: C,
        format: Prerequisite.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Prerequisite
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(prerequisites)))
    }
}
