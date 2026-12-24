//
//  StringInterpolation+OptionalFeature.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: CharacterOption.OptionType

    /// Appends a formatted ``FifthEdition/CharacterOption/OptionType``.
    ///
    /// - Parameters:
    ///   - characterOptionType: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ characterOptionType: CharacterOption.OptionType,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(characterOptionType, format: .characterOptionType, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/CharacterOption/OptionType``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - characterOptionType: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ characterOptionType: CharacterOption.OptionType,
        format: CharacterOption.OptionType.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(characterOptionType)))
    }

    /// Appends a formatted collection of ``FifthEdition/CharacterOption/OptionType`` values.
    ///
    /// - Parameters:
    ///   - characterOptionTypes: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ characterOptionTypes: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == CharacterOption.OptionType
    {
        appendInterpolation(characterOptionTypes, format: .characterOptionTypes(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/CharacterOption/OptionType`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - characterOptionTypes: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ characterOptionTypes: C,
        format: CharacterOption.OptionType.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == CharacterOption.OptionType
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(characterOptionTypes)))
    }

    // MARK: OptionalFeatureType

    /// Appends a formatted ``FifthEdition/OptionalFeatureType``.
    ///
    /// - Parameters:
    ///   - optionalFeatureType: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ optionalFeatureType: OptionalFeatureType,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(optionalFeatureType, format: .optionalFeatureType, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/OptionalFeatureType``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - optionalFeatureType: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ optionalFeatureType: OptionalFeatureType,
        format: OptionalFeatureType.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(optionalFeatureType)))
    }

    /// Appends a formatted collection of ``FifthEdition/OptionalFeatureType`` values.
    ///
    /// - Parameters:
    ///   - optionalFeatureTypes: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ optionalFeatureTypes: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == OptionalFeatureType
    {
        appendInterpolation(optionalFeatureTypes, format: .optionalFeatureTypes(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/OptionalFeatureType`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - optionalFeatureTypes: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ optionalFeatureTypes: C,
        format: OptionalFeatureType.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == OptionalFeatureType
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(optionalFeatureTypes)))
    }

    // MARK: ResourceCost

    /// Appends a formatted ``FifthEdition/ResourceCost``.
    ///
    /// - Parameters:
    ///   - resourceCost: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ resourceCost: ResourceCost,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(resourceCost, format: .resourceCost, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/ResourceCost``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - resourceCost: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ resourceCost: ResourceCost,
        format: ResourceCost.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(resourceCost)))
    }
}
