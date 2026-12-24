//
//  StringInterpolation+Item.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: Item.Armor

    /// Appends a formatted ``FifthEdition/Item/Armor``.
    ///
    /// - Parameters:
    ///   - armor: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ armor: Item.Armor,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(armor, format: .itemArmor, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Item/Armor``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - armor: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ armor: Item.Armor,
        format: Item.Armor.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(armor)))
    }

    // MARK: Item.Attunement

    /// Appends a formatted ``FifthEdition/Item/Attunement``.
    ///
    /// - Parameters:
    ///   - attunement: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ attunement: Item.Attunement,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(attunement, format: .itemAttunement(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Item/Attunement``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - attunement: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ attunement: Item.Attunement,
        format: Item.Attunement.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(attunement)))
    }

    // MARK: Item.Classification

    /// Appends a formatted ``FifthEdition/Item/Classification``.
    ///
    /// - Parameters:
    ///   - classification: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ classification: Item.Classification,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(classification, format: .itemClassification(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Item/Classification``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - classification: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ classification: Item.Classification,
        format: Item.Classification.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(classification)))
    }

    // MARK: Item.Cost

    /// Appends a formatted ``FifthEdition/Item/Cost``.
    ///
    /// - Parameters:
    ///   - cost: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ cost: Item.Cost,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(cost, format: .itemCost(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Item/Cost``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - cost: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ cost: Item.Cost,
        format: Item.Cost.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(cost)))
    }

    // MARK: Item.Dimensions

    /// Appends a formatted ``FifthEdition/Item/Dimensions``.
    ///
    /// - Parameters:
    ///   - dimensions: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ dimensions: Item.Dimensions,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(dimensions, format: .itemDimensions, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Item/Dimensions``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - dimensions: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ dimensions: Item.Dimensions,
        format: Item.Dimensions.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(dimensions)))
    }

    // MARK: Item.Properties

    /// Appends a formatted ``FifthEdition/Item/Properties``.
    ///
    /// - Parameters:
    ///   - properties: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ properties: Item.Properties,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(properties, format: .itemProperties(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Item/Properties``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - properties: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ properties: Item.Properties,
        format: Item.Properties.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(properties)))
    }

    // MARK: Item.Transport

    /// Appends a formatted ``FifthEdition/Item/Transport``.
    ///
    /// - Parameters:
    ///   - transport: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ transport: Item.Transport,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(transport, format: .itemTransport(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Item/Transport``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - transport: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ transport: Item.Transport,
        format: Item.Transport.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(transport)))
    }

    // MARK: Item.WeaponDamage

    /// Appends a formatted ``FifthEdition/Item/WeaponDamage``.
    ///
    /// - Parameters:
    ///   - damage: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ damage: Item.WeaponDamage,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(damage, format: .weaponDamage(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Item/WeaponDamage``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - damage: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ damage: Item.WeaponDamage,
        format: Item.WeaponDamage.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(damage)))
    }

    // MARK: Item.Weight

    /// Appends a formatted ``FifthEdition/Item/Weight``.
    ///
    /// - Parameters:
    ///   - weight: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ weight: Item.Weight,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(weight, format: .itemWeight, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Item/Weight``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - weight: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ weight: Item.Weight,
        format: Item.Weight.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(weight)))
    }

    // MARK: ItemMastery

    /// Appends a formatted collection of ``FifthEdition/ItemMastery`` values with their sources.
    ///
    /// - Parameters:
    ///   - itemMasteries: Values to format.
    ///   - style: Markup style to display the formatted values in, usually that of the environment.
    ///   - locale: Locale to format the values in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ itemMasteries: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Sourced<ItemMastery>
    {
        let format: ItemMastery.ListFormatStyle<C> = .itemMasteries()
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(itemMasteries)))
    }

    // MARK: Rarity

    /// Appends a formatted ``FifthEdition/Rarity``.
    ///
    /// - Parameters:
    ///   - rarity: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ rarity: Rarity,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(rarity, format: .rarity(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Rarity``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - rarity: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ rarity: Rarity,
        format: Rarity.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(rarity)))
    }
}
