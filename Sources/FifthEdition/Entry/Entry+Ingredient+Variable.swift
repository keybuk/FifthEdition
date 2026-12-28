//
//  Entry+Ingredient+Variable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

extension Entry.Ingredient {
    /// Variable in the text of an ingredient, which one of its amounts fills in.
    ///
    /// ## Format
    /// The number of the amount, optionally followed by a slash and letters that say how to write it:
    ///
    /// | Letter | Meaning |
    /// | --- | --- |
    /// | `c` | Round up. |
    /// | `f` | Round down. |
    /// | `r` | Round to the nearest whole number. |
    /// | `t` | Begin with a capital letter. |
    /// | `v` | Write decimals as a fraction, such as "1½". |
    /// | `x` | Write the number in words, such as "one and one-half". |
    ///
    /// For example, `amount1/v` is the first amount with a fraction, and `amount2/xt` is the second in words that
    /// begin a sentence.
    struct Variable: Equatable, Hashable, Sendable {
        /// Number of the amount.
        var index: Int

        /// Whether the text begins with a capital letter.
        var isCapitalized = false

        /// How the amount is written.
        var notation: Notation = .decimal

        /// How the amount is rounded, or `nil` when it isn't.
        var rounding: FloatingPointRoundingRule?
    }
}

extension Entry.Ingredient.Variable {
    /// Creates a variable from the name given to it in inline markup.
    /// - Parameter name: Name of the variable, such as `amount1/v`.
    /// - Returns: `nil` if the name isn't that of an amount.
    init?(_ name: String) {
        let parts = name.split(separator: "/", maxSplits: 1)
        guard let amount = parts.first, amount.hasPrefix(Entry.Ingredient.amountPrefix),
              let index = Int(amount.dropFirst(Entry.Ingredient.amountPrefix.count))
        else { return nil }

        self.index = index
        for letter in parts.count > 1 ? parts[1] : "" {
            switch letter {
            // amount1/c
            case "c": rounding = .up
            // amount1/f
            case "f": rounding = .down
            // amount1/r
            case "r": rounding = .toNearestOrAwayFromZero
            // amount1/t
            case "t": isCapitalized = true
            // amount1/v
            case "v": notation = .fraction
            // amount1/x
            case "x": notation = .words
            default: return nil
            }
        }
    }
}

extension Entry.Ingredient.Variable {
    /// How an amount is written.
    enum Notation: Equatable, Hashable, Sendable {
        /// Digits, with any decimals.
        case decimal

        /// Digits, with a fraction in place of decimals.
        case fraction

        /// Words.
        case words
    }
}

extension Entry.Ingredient.Variable {
    /// Returns the text that fills in the variable.
    /// - Parameters:
    ///   - amount: Amount of the ingredient.
    ///   - locale: Locale to format digits in. Words are in English, like the text around them.
    /// - Returns: Amount as the variable writes it, or in digits when there is no fraction or word for it.
    func text(for amount: Double, locale: Locale) -> String {
        let amount = rounded(amount)
        let text = switch notation {
        case .decimal: nil as String?
        case .fraction: amount.formattedWithFraction(locale: locale)
        case .words: amount.spelledOutWithFraction()
        }

        guard let text else { return amount.formatted(.number.precision(.fractionLength(0...2)).locale(locale)) }

        return if isCapitalized { text.prefix(1).uppercased() + text.dropFirst() } else { text }
    }

    /// Returns an amount, rounded as the variable says.
    /// - Parameter amount: Amount of the ingredient.
    func rounded(_ amount: Double) -> Double {
        if let rounding { amount.rounded(rounding) } else { amount }
    }
}
