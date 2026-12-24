//
//  Double+Fraction.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Double {
    /// Formats the number with a fraction in place of its decimals, such as "1½".
    /// - Parameter locale: Locale to format the number in.
    /// - Returns: The formatted number, or `nil` when the decimals aren't one of the fractions that have a character.
    func formattedWithFraction(locale: Locale) -> String? {
        let whole = rounded(.towardZero)
        let number: FloatingPointFormatStyle<Double> = .number.locale(locale)
        guard self != whole else { return formatted(number) }

        // The data rounds thirds to two or three places.
        let fractions: [(value: Double, character: String)] = [
            (0.125, "⅛"),
            (0.25, "¼"),
            (1 / 3, "⅓"),
            (0.375, "⅜"),
            (0.5, "½"),
            (0.625, "⅝"),
            (2 / 3, "⅔"),
            (0.75, "¾"),
            (0.875, "⅞"),
        ]
        guard let fraction = fractions.first(where: { abs(self - whole - $0.value) < 0.005 }) else { return nil }
        return whole == 0 ? fraction.character : whole.formatted(number) + fraction.character
    }
}
