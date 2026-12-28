//
//  StringInterpolation+Recipe.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: Recipe.Servings

    /// Appends a formatted `Recipe.Servings`.
    ///
    /// - Parameters:
    ///   - servings: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ servings: Recipe.Servings,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(servings, format: .recipeServings, style: style, locale: locale)
    }

    /// Appends a `Recipe.Servings`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - servings: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ servings: Recipe.Servings,
        format: Recipe.Servings.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(servings)))
    }

    // MARK: Recipe.TimeType

    /// Appends a formatted `Recipe.TimeType`.
    ///
    /// - Parameters:
    ///   - timeType: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ timeType: Recipe.TimeType,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(timeType, format: .recipeTimeType, style: style, locale: locale)
    }

    /// Appends a `Recipe.TimeType`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - timeType: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ timeType: Recipe.TimeType,
        format: Recipe.TimeType.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(timeType)))
    }

    // MARK: Recipe time

    /// Appends a range of minutes that a recipe takes, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - minutes: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ minutes: ClosedRange<Int>,
        format: RecipeTimeFormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(minutes)))
    }
}
