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
    /// - Parameter die: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ die: Die) {
        appendInterpolation(die, format: .die.attributed)
    }

    /// Appends a ``FifthEdition/Die``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - die: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ die: Die, format: Die.FormatStyle) {
        appendInterpolation(die, format: format.attributed)
    }

    /// Appends a formatted ``FifthEdition/Dice``.
    ///
    /// - Parameter dice: Value to format.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ dice: Dice) {
        appendInterpolation(dice, format: .dice.attributed)
    }

    /// Appends a ``FifthEdition/Dice``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - dice: Value to format.
    ///   - format: Format style to use.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ dice: Dice, format: Dice.FormatStyle) {
        appendInterpolation(dice, format: format.attributed)
    }
}

#Preview {
    ScrollView {
        VStack(alignment: .leading) {
            Text(verbatim: "Die")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Die.d20)")

            Text(verbatim: "Dice")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Dice(.d6, count: 4, modifier: 10))")
        }
    }
    .padding()
}
