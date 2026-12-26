//
//  StringInterpolation+Deity.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: CustomProperty

    /// Appends a formatted `CustomProperty`.
    ///
    /// - Parameters:
    ///   - customProperty: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ customProperty: CustomProperty,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(customProperty, format: .customProperty, style: style, locale: locale)
    }

    /// Appends a `CustomProperty`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - customProperty: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ customProperty: CustomProperty,
        format: CustomProperty.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(customProperty)))
    }

    // MARK: DeityTitle

    /// Appends the title of a deity, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - deityTitle: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ deityTitle: String,
        format: DeityTitleFormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(deityTitle)))
    }

    // MARK: Domain

    /// Appends a formatted `Domain`.
    ///
    /// - Parameters:
    ///   - domain: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ domain: Domain,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(domain, format: .domain, style: style, locale: locale)
    }

    /// Appends a `Domain`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - domain: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ domain: Domain,
        format: Domain.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(domain)))
    }

    /// Appends a formatted collection of `Domain` values.
    ///
    /// - Parameters:
    ///   - domains: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ domains: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Domain
    {
        appendInterpolation(domains, format: .domains(), style: style, locale: locale)
    }

    /// Appends a collection of `Domain` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - domains: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ domains: C,
        format: Domain.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Domain
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(domains)))
    }
}
