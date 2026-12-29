//
//  StringInterpolation+Entry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    /// Appends an entry that is displayed as text, in a markup style.
    ///
    /// Strings, integers, bonuses, dice, links, and ingredients and inline entries made only of those are text, which
    /// is when `Entry.isText` is true. This is the text path of
    /// ``EntryView``, which a view uses directly to join the text of an entry with text of its own. Any other entry
    /// is displayed by ``EntryView``, and nothing is appended for it.
    ///
    /// An interpolation cannot read the environment, so a view passes the style set by
    /// ``SwiftUICore/View/markupStyle(_:)``, and its locale:
    /// ```swift
    /// @Environment(\.locale) private var locale
    /// @Environment(\.markupStyle) private var markupStyle
    ///
    /// var body: some View {
    ///     Text("\(entry: entry, style: markupStyle, locale: locale)")
    /// }
    /// ```
    ///
    /// - Parameters:
    ///   - entry: Entry to display.
    ///   - style: Markup style to display markup in, usually that of the environment.
    ///   - locale: Locale to use for the display text of tags, and for numbers.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(entry: Entry, style: any MarkupStyle, locale: Locale = .autoupdatingCurrent) {
        appendInterpolation(style.resolve(AttributedString(entry: entry, locale: locale) ?? AttributedString()))
    }

    /// Appends an `Entry.AbilityFormula`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - formula: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ formula: Entry.AbilityFormula,
        format: Entry.AbilityFormula.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(formula)))
    }

    /// Appends a formatted `Entry.AbilityGeneric`.
    ///
    /// - Parameters:
    ///   - formula: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ formula: Entry.AbilityGeneric,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(formula, format: .abilityGeneric, style: style, locale: locale)
    }

    /// Appends an `Entry.AbilityGeneric`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - formula: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ formula: Entry.AbilityGeneric,
        format: Entry.AbilityGeneric.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(formula)))
    }

    /// Appends a formatted `Entry.Statblock`.
    ///
    /// - Parameters:
    ///   - statblock: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ statblock: Entry.Statblock,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(statblock, format: .statblock, style: style, locale: locale)
    }

    /// Appends a `Entry.Statblock`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - statblock: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ statblock: Entry.Statblock,
        format: Entry.Statblock.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(statblock)))
    }

    /// Appends a formatted `Entry.Table.Cell.Roll`.
    ///
    /// - Parameters:
    ///   - tableRoll: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ tableRoll: Entry.Table.Cell.Roll,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(tableRoll, format: .tableRoll, style: style, locale: locale)
    }

    /// Appends a `Entry.Table.Cell.Roll`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - tableRoll: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ tableRoll: Entry.Table.Cell.Roll,
        format: Entry.Table.Cell.Roll.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(tableRoll)))
    }
}

#Preview {
    VStack(alignment: .leading) {
        Text("\(entry: "The target has the {@condition poisoned} condition.", style: .default)")
        Text("\(entry: .string("{@hit 5} to hit, {@damage 1d8 + 3} slashing damage."), style: .default)")
        Text("\(Entry.AbilityFormula(name: "Spell", attributes: [.wisdom]), format: .abilityDc(), style: .default)")
        Text("\(Entry.AbilityGeneric(name: "Miles per hour", entry: "Speed ÷ 10"), style: .default)")
        Text("\(Entry.Statblock(name: "Goblin", source: "MM", tag: .creature), style: .default)")
        Text("\(Entry.Table.Cell.Roll.range(min: 97, max: 0, pad: true), style: .default)")
    }
    .padding()
}
