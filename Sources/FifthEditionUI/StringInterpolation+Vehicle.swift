//
//  StringInterpolation+Vehicle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: VehicleCapacity

    /// Appends a formatted ``FifthEdition/VehicleCapacity``.
    ///
    /// - Parameters:
    ///   - vehicleCapacity: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleCapacity: VehicleCapacity,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(vehicleCapacity, format: .vehicleCapacity, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/VehicleCapacity``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehicleCapacity: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleCapacity: VehicleCapacity,
        format: VehicleCapacity.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehicleCapacity)))
    }

    // MARK: VehicleCargo

    /// Appends a formatted ``FifthEdition/VehicleCargo``.
    ///
    /// - Parameters:
    ///   - vehicleCargo: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleCargo: VehicleCargo,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(vehicleCargo, format: .vehicleCargo, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/VehicleCargo``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehicleCargo: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleCargo: VehicleCargo,
        format: VehicleCargo.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehicleCargo)))
    }

    // MARK: VehicleDimensions

    /// Appends a formatted ``FifthEdition/VehicleDimensions``.
    ///
    /// - Parameters:
    ///   - vehicleDimensions: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleDimensions: VehicleDimensions,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(vehicleDimensions, format: .vehicleDimensions(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/VehicleDimensions``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehicleDimensions: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleDimensions: VehicleDimensions,
        format: VehicleDimensions.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehicleDimensions)))
    }

    // MARK: VehicleHitPoints

    /// Appends a formatted ``FifthEdition/VehicleHitPoints``.
    ///
    /// - Parameters:
    ///   - vehicleHitPoints: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleHitPoints: VehicleHitPoints,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(vehicleHitPoints, format: .vehicleHitPoints(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/VehicleHitPoints``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehicleHitPoints: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleHitPoints: VehicleHitPoints,
        format: VehicleHitPoints.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehicleHitPoints)))
    }

    // MARK: VehiclePace

    /// Appends a formatted ``FifthEdition/VehiclePace``.
    ///
    /// - Parameters:
    ///   - vehiclePace: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehiclePace: VehiclePace,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(vehiclePace, format: .vehiclePace(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/VehiclePace``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehiclePace: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehiclePace: VehiclePace,
        format: VehiclePace.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehiclePace)))
    }

    /// Appends how far a vehicle travels, for each way that it moves.
    ///
    /// - Parameters:
    ///   - vehiclePaces: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehiclePaces: [Movement: VehiclePace],
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(vehiclePaces, format: .vehiclePaces(), style: style, locale: locale)
    }

    /// Appends how far a vehicle travels, for each way that it moves, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehiclePaces: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehiclePaces: [Movement: VehiclePace],
        format: VehiclePace.ListFormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehiclePaces)))
    }

    // MARK: VehicleStation.Cost

    /// Appends a formatted ``FifthEdition/VehicleStation/Cost``.
    ///
    /// - Parameters:
    ///   - cost: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ cost: VehicleStation.Cost,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(cost, format: .vehicleStationCost(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/VehicleStation/Cost``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - cost: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ cost: VehicleStation.Cost,
        format: VehicleStation.Cost.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(cost)))
    }

    /// Appends a formatted collection of ``FifthEdition/VehicleStation/Cost`` values.
    ///
    /// - Parameters:
    ///   - vehicleStationCosts: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ vehicleStationCosts: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == VehicleStation.Cost
    {
        appendInterpolation(vehicleStationCosts, format: .vehicleStationCosts(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/VehicleStation/Cost`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehicleStationCosts: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ vehicleStationCosts: C,
        format: VehicleStation.Cost.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == VehicleStation.Cost
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehicleStationCosts)))
    }

    // MARK: VehicleTerrain

    /// Appends a formatted ``FifthEdition/VehicleTerrain``.
    ///
    /// - Parameters:
    ///   - vehicleTerrain: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleTerrain: VehicleTerrain,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(vehicleTerrain, format: .vehicleTerrain(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/VehicleTerrain``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehicleTerrain: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleTerrain: VehicleTerrain,
        format: VehicleTerrain.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehicleTerrain)))
    }

    /// Appends a formatted collection of ``FifthEdition/VehicleTerrain`` values.
    ///
    /// - Parameters:
    ///   - vehicleTerrains: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ vehicleTerrains: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == VehicleTerrain
    {
        appendInterpolation(vehicleTerrains, format: .vehicleTerrains(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/VehicleTerrain`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehicleTerrains: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ vehicleTerrains: C,
        format: VehicleTerrain.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == VehicleTerrain
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehicleTerrains)))
    }

    // MARK: VehicleUpgradeType

    /// Appends a formatted ``FifthEdition/VehicleUpgradeType``.
    ///
    /// - Parameters:
    ///   - vehicleUpgradeType: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleUpgradeType: VehicleUpgradeType,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(vehicleUpgradeType, format: .vehicleUpgradeType(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/VehicleUpgradeType``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehicleUpgradeType: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleUpgradeType: VehicleUpgradeType,
        format: VehicleUpgradeType.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehicleUpgradeType)))
    }

    /// Appends a formatted collection of ``FifthEdition/VehicleUpgradeType`` values.
    ///
    /// - Parameters:
    ///   - vehicleUpgradeTypes: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ vehicleUpgradeTypes: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == VehicleUpgradeType
    {
        appendInterpolation(vehicleUpgradeTypes, format: .vehicleUpgradeTypes(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/VehicleUpgradeType`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehicleUpgradeTypes: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ vehicleUpgradeTypes: C,
        format: VehicleUpgradeType.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == VehicleUpgradeType
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehicleUpgradeTypes)))
    }
}
