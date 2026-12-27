//
//  StringInterpolation+BastionFacility.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: BastionFacility.HirelingCount

    /// Appends a formatted `BastionFacility.HirelingCount`.
    ///
    /// - Parameters:
    ///   - hirelingCount: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ hirelingCount: BastionFacility.HirelingCount,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(hirelingCount, format: .bastionFacilityHirelingCount, style: style, locale: locale)
    }

    /// Appends a `BastionFacility.HirelingCount`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - hirelingCount: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ hirelingCount: BastionFacility.HirelingCount,
        format: BastionFacility.HirelingCount.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(hirelingCount)))
    }

    /// Appends a formatted collection of `BastionFacility.HirelingCount` values.
    ///
    /// - Parameters:
    ///   - hirelingCounts: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ hirelingCounts: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == BastionFacility.HirelingCount
    {
        appendInterpolation(hirelingCounts, format: .bastionFacilityHirelingCounts(), style: style, locale: locale)
    }

    /// Appends a collection of `BastionFacility.HirelingCount` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - hirelingCounts: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ hirelingCounts: C,
        format: BastionFacility.HirelingCount.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == BastionFacility.HirelingCount
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(hirelingCounts)))
    }

    // MARK: BastionFacility.Order

    /// Appends a formatted `BastionFacility.Order`.
    ///
    /// - Parameters:
    ///   - order: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ order: BastionFacility.Order,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(order, format: .bastionFacilityOrder, style: style, locale: locale)
    }

    /// Appends a `BastionFacility.Order`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - order: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ order: BastionFacility.Order,
        format: BastionFacility.Order.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(order)))
    }

    /// Appends a formatted collection of `BastionFacility.Order` values.
    ///
    /// - Parameters:
    ///   - orders: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ orders: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == BastionFacility.Order
    {
        appendInterpolation(orders, format: .bastionFacilityOrders(), style: style, locale: locale)
    }

    /// Appends a collection of `BastionFacility.Order` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - orders: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ orders: C,
        format: BastionFacility.Order.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == BastionFacility.Order
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(orders)))
    }

    // MARK: BastionFacility.Space

    /// Appends a formatted `BastionFacility.Space`.
    ///
    /// - Parameters:
    ///   - space: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ space: BastionFacility.Space,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(space, format: .bastionFacilitySpace(), style: style, locale: locale)
    }

    /// Appends a `BastionFacility.Space`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - space: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ space: BastionFacility.Space,
        format: BastionFacility.Space.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(space)))
    }

    /// Appends a formatted collection of `BastionFacility.Space` values.
    ///
    /// - Parameters:
    ///   - spaces: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ spaces: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == BastionFacility.Space
    {
        appendInterpolation(spaces, format: .bastionFacilitySpaces(), style: style, locale: locale)
    }

    /// Appends a collection of `BastionFacility.Space` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - spaces: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ spaces: C,
        format: BastionFacility.Space.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == BastionFacility.Space
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(spaces)))
    }
}
