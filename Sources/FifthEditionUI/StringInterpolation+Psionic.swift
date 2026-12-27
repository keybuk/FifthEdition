//
//  StringInterpolation+Psionic.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/26/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: Psionic.Order

    /// Appends a formatted `Psionic.Order`.
    ///
    /// - Parameters:
    ///   - psionicOrder: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ psionicOrder: Psionic.Order,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(psionicOrder, format: .psionicOrder, style: style, locale: locale)
    }

    /// Appends a `Psionic.Order`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - psionicOrder: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ psionicOrder: Psionic.Order,
        format: Psionic.Order.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(psionicOrder)))
    }

    // MARK: Psionic.PsionicType

    /// Appends a formatted `Psionic.PsionicType`.
    ///
    /// - Parameters:
    ///   - psionicType: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ psionicType: Psionic.PsionicType,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(psionicType, format: .psionicType, style: style, locale: locale)
    }

    /// Appends a `Psionic.PsionicType`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - psionicType: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ psionicType: Psionic.PsionicType,
        format: Psionic.PsionicType.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(psionicType)))
    }
}
