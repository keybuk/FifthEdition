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

    // MARK: Vehicle.Capacity

    /// Appends a formatted ``FifthEdition/Vehicle/Capacity``.
    ///
    /// - Parameters:
    ///   - vehicleCapacity: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleCapacity: Vehicle.Capacity,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(vehicleCapacity, format: .vehicleCapacity, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Vehicle/Capacity``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehicleCapacity: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleCapacity: Vehicle.Capacity,
        format: Vehicle.Capacity.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehicleCapacity)))
    }

    // MARK: Vehicle.Cargo

    /// Appends a formatted ``FifthEdition/Vehicle/Cargo``.
    ///
    /// - Parameters:
    ///   - vehicleCargo: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleCargo: Vehicle.Cargo,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(vehicleCargo, format: .vehicleCargo, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Vehicle/Cargo``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehicleCargo: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleCargo: Vehicle.Cargo,
        format: Vehicle.Cargo.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehicleCargo)))
    }

    // MARK: Vehicle.Dimensions

    /// Appends a formatted ``FifthEdition/Vehicle/Dimensions``.
    ///
    /// - Parameters:
    ///   - vehicleDimensions: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleDimensions: Vehicle.Dimensions,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(vehicleDimensions, format: .vehicleDimensions(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Vehicle/Dimensions``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehicleDimensions: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleDimensions: Vehicle.Dimensions,
        format: Vehicle.Dimensions.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehicleDimensions)))
    }

    // MARK: Vehicle.HitPoints

    /// Appends a formatted ``FifthEdition/Vehicle/HitPoints``.
    ///
    /// - Parameters:
    ///   - vehicleHitPoints: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleHitPoints: Vehicle.HitPoints,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(vehicleHitPoints, format: .vehicleHitPoints(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Vehicle/HitPoints``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehicleHitPoints: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleHitPoints: Vehicle.HitPoints,
        format: Vehicle.HitPoints.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehicleHitPoints)))
    }

    // MARK: Vehicle.Pace

    /// Appends a formatted ``FifthEdition/Vehicle/Pace``.
    ///
    /// - Parameters:
    ///   - vehiclePace: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehiclePace: Vehicle.Pace,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(vehiclePace, format: .vehiclePace(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Vehicle/Pace``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehiclePace: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehiclePace: Vehicle.Pace,
        format: Vehicle.Pace.FormatStyle,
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
        _ vehiclePaces: [Movement: Vehicle.Pace],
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
        _ vehiclePaces: [Movement: Vehicle.Pace],
        format: Vehicle.Pace.ListFormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehiclePaces)))
    }

    // MARK: Vehicle.Station.Cost

    /// Appends a formatted ``FifthEdition/Vehicle/Station/Cost``.
    ///
    /// - Parameters:
    ///   - cost: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ cost: Vehicle.Station.Cost,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(cost, format: .vehicleStationCost(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Vehicle/Station/Cost``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - cost: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ cost: Vehicle.Station.Cost,
        format: Vehicle.Station.Cost.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(cost)))
    }

    /// Appends a formatted collection of ``FifthEdition/Vehicle/Station/Cost`` values.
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
        where C.Element == Vehicle.Station.Cost
    {
        appendInterpolation(vehicleStationCosts, format: .vehicleStationCosts(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/Vehicle/Station/Cost`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehicleStationCosts: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ vehicleStationCosts: C,
        format: Vehicle.Station.Cost.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Vehicle.Station.Cost
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehicleStationCosts)))
    }

    // MARK: Vehicle.Terrain

    /// Appends a formatted ``FifthEdition/Vehicle/Terrain``.
    ///
    /// - Parameters:
    ///   - vehicleTerrain: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleTerrain: Vehicle.Terrain,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(vehicleTerrain, format: .vehicleTerrain(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Vehicle/Terrain``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehicleTerrain: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ vehicleTerrain: Vehicle.Terrain,
        format: Vehicle.Terrain.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(vehicleTerrain)))
    }

    /// Appends a formatted collection of ``FifthEdition/Vehicle/Terrain`` values.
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
        where C.Element == Vehicle.Terrain
    {
        appendInterpolation(vehicleTerrains, format: .vehicleTerrains(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/Vehicle/Terrain`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - vehicleTerrains: Values to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ vehicleTerrains: C,
        format: Vehicle.Terrain.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Vehicle.Terrain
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
