//
//  StringInterpolation+Effect.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: ActivationTime

    /// Appends a formatted ``FifthEdition/ActivationTime``.
    ///
    /// - Parameters:
    ///   - activationTime: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ activationTime: ActivationTime,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(activationTime, format: .activationTime(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/ActivationTime``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - activationTime: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ activationTime: ActivationTime,
        format: ActivationTime.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(activationTime)))
    }

    /// Appends a formatted collection of ``FifthEdition/ActivationTime`` values.
    ///
    /// - Parameters:
    ///   - activationTimes: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ activationTimes: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == ActivationTime
    {
        appendInterpolation(activationTimes, format: .activationTimes(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/ActivationTime`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - activationTimes: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ activationTimes: C,
        format: ActivationTime.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == ActivationTime
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(activationTimes)))
    }

    // MARK: EffectDistance

    /// Appends a formatted ``FifthEdition/EffectDistance``.
    ///
    /// - Parameters:
    ///   - effectDistance: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ effectDistance: EffectDistance,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(effectDistance, format: .effectDistance(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/EffectDistance``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - effectDistance: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ effectDistance: EffectDistance,
        format: EffectDistance.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(effectDistance)))
    }

    // MARK: EffectDuration

    /// Appends a formatted ``FifthEdition/EffectDuration``.
    ///
    /// - Parameters:
    ///   - effectDuration: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ effectDuration: EffectDuration,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(effectDuration, format: .effectDuration, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/EffectDuration``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - effectDuration: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ effectDuration: EffectDuration,
        format: EffectDuration.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(effectDuration)))
    }

    /// Appends a formatted collection of ``FifthEdition/EffectDuration`` values.
    ///
    /// - Parameters:
    ///   - effectDurations: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ effectDurations: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == EffectDuration
    {
        appendInterpolation(effectDurations, format: .effectDurations(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/EffectDuration`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - effectDurations: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ effectDurations: C,
        format: EffectDuration.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == EffectDuration
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(effectDurations)))
    }

    // MARK: EffectRange

    /// Appends a formatted ``FifthEdition/EffectRange``.
    ///
    /// - Parameters:
    ///   - effectRange: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ effectRange: EffectRange,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(effectRange, format: .effectRange(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/EffectRange``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - effectRange: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ effectRange: EffectRange,
        format: EffectRange.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(effectRange)))
    }
}
