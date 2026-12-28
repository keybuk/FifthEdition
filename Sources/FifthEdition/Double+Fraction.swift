//
//  Double+Fraction.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Double {
    /// Fractions that have a character, with the words for each.
    ///
    /// The data rounds thirds and sixths to two or three places, so a number needs only to be close to one of these.
    private static let fractions: [(value: Double, character: String, words: String)] = [
        (0.125, "⅛", "one-eighth"),
        (1 / 6, "⅙", "one-sixth"),
        (0.25, "¼", "one-quarter"),
        (1 / 3, "⅓", "one-third"),
        (0.375, "⅜", "three-eighths"),
        (0.5, "½", "one-half"),
        (0.625, "⅝", "five-eighths"),
        (2 / 3, "⅔", "two-thirds"),
        (0.75, "¾", "three-quarters"),
        (5 / 6, "⅚", "five-sixths"),
        (0.875, "⅞", "seven-eighths"),
    ]

    /// Fraction that the decimals of the number stand for, or `nil` when they aren't one that has a character.
    private var fraction: (value: Double, character: String, words: String)? {
        let decimals = self - rounded(.towardZero)
        return Self.fractions.first { abs(decimals - $0.value) < 0.005 }
    }

    /// Formats the number with a fraction in place of its decimals, such as "1½".
    /// - Parameter locale: Locale to format the number in.
    /// - Returns: The formatted number, or `nil` when the decimals aren't one of the fractions that have a character.
    func formattedWithFraction(locale: Locale) -> String? {
        let whole = rounded(.towardZero)
        let number: FloatingPointFormatStyle<Double> = .number.locale(locale)
        guard self != whole else { return formatted(number) }

        guard let fraction else { return nil }
        return whole == 0 ? fraction.character : whole.formatted(number) + fraction.character
    }

    /// Formats the number in English words, such as "one and one-half".
    /// - Returns: The number in words, or `nil` when its decimals aren't one of the fractions that have a character.
    func spelledOutWithFraction() -> String? {
        let whole = rounded(.towardZero)

        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "en_US")
        formatter.numberStyle = .spellOut
        let words = formatter.string(from: whole as NSNumber)
        guard self != whole else { return words }

        guard let fraction, let words else { return nil }
        return if whole == 0 { fraction.words } else { "\(words) and \(fraction.words)" }
    }
}
