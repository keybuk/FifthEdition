//
//  StringInterpolation+Hazards.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: HazardType

    /// Appends a formatted ``FifthEdition/HazardType``.
    ///
    /// - Parameters:
    ///   - hazardType: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ hazardType: HazardType,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(hazardType, format: .hazardType(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/HazardType``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - hazardType: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ hazardType: HazardType,
        format: HazardType.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(hazardType)))
    }

    // MARK: ThreatRating

    /// Appends a formatted ``FifthEdition/ThreatRating``.
    ///
    /// - Parameters:
    ///   - threatRating: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ threatRating: ThreatRating,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(threatRating, format: .threatRating(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/ThreatRating``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - threatRating: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ threatRating: ThreatRating,
        format: ThreatRating.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(threatRating)))
    }

    /// Appends a formatted collection of ``FifthEdition/ThreatRating`` values.
    ///
    /// - Parameters:
    ///   - threatRatings: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ threatRatings: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == ThreatRating
    {
        appendInterpolation(threatRatings, format: .threatRatings(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/ThreatRating`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - threatRatings: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ threatRatings: C,
        format: ThreatRating.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == ThreatRating
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(threatRatings)))
    }

    // MARK: TrapType

    /// Appends a formatted ``FifthEdition/TrapType``.
    ///
    /// - Parameters:
    ///   - trapType: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ trapType: TrapType,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(trapType, format: .trapType(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/TrapType``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - trapType: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ trapType: TrapType,
        format: TrapType.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(trapType)))
    }
}
