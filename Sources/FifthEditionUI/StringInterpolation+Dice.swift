//
//  StringInterpolation+Dice.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/14/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    /// Appends a formatted ``FifthEdition/Die``.
    ///
    /// - Parameters:
    ///   - die: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ die: Die, style: any MarkupStyle, locale: Locale = .autoupdatingCurrent) {
        appendInterpolation(die, format: .die, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Die``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - die: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ die: Die,
        format: Die.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(die)))
    }

    /// Appends a formatted ``FifthEdition/Dice``.
    ///
    /// - Parameters:
    ///   - dice: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ dice: Dice, style: any MarkupStyle, locale: Locale = .autoupdatingCurrent) {
        appendInterpolation(dice, format: .dice, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Dice``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - dice: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ dice: Dice,
        format: Dice.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(dice)))
    }
}

#Preview {
    ScrollView {
        VStack(alignment: .leading) {
            Text(verbatim: "Die")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Die.d20, style: .default)")

            Text(verbatim: "Dice")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Dice(.d6, count: 4, modifier: 10), style: .default)")
        }
    }
    .padding()
}
