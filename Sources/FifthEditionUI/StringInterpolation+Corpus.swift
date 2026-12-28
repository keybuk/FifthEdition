//
//  StringInterpolation+Corpus.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: Adventure.Level

    /// Appends a formatted `Adventure.Level`.
    ///
    /// - Parameters:
    ///   - adventureLevel: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ adventureLevel: Adventure.Level,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(adventureLevel, format: .adventureLevel(), style: style, locale: locale)
    }

    /// Appends an `Adventure.Level`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - adventureLevel: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ adventureLevel: Adventure.Level,
        format: Adventure.Level.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(adventureLevel)))
    }

    // MARK: Contents

    /// Appends a formatted `Contents`.
    ///
    /// - Parameters:
    ///   - contents: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ contents: Contents,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(contents, format: .contents(), style: style, locale: locale)
    }

    /// Appends a `Contents`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - contents: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ contents: Contents,
        format: Contents.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(contents)))
    }

    // MARK: Ordinal

    /// Appends a formatted `Ordinal`.
    ///
    /// - Parameters:
    ///   - ordinal: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ ordinal: Ordinal,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(ordinal, format: .ordinal(), style: style, locale: locale)
    }

    /// Appends an `Ordinal`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - ordinal: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ ordinal: Ordinal,
        format: Ordinal.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(ordinal)))
    }
}
