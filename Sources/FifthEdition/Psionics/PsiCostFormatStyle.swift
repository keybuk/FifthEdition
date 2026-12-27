//
//  PsiCostFormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation

/// Converts between costs in psi points and their textual representations.
///
/// A cost is a range when the character chooses how many points to spend.
///
/// For example:
/// ```swift
/// (7...7).formatted(.psiCost)
/// // "7 psi"
///
/// (1...7).formatted(.psiCost)
/// // "1–7 psi"
/// ```
public struct PsiCostFormatStyle: FormatStyle, Sendable {
    /// The locale of the format style.
    public var locale: Locale

    /// Creates a format style.
    ///
    /// - Parameter locale: The locale of the format style.
    public init(locale: Locale = .autoupdatingCurrent) {
        self.locale = locale
    }

    /// Modifies the format style to use the specified locale.
    public func locale(_ locale: Locale) -> Self {
        var new = self
        new.locale = locale
        return new
    }
}

public extension PsiCostFormatStyle {
    /// Converts between costs in psi points and their attributed textual representations.
    struct Attributed: FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: PsiCostFormatStyle

        /// Formats a value, using this style.
        public func format(_ value: ClosedRange<Int>) -> AttributedString {
            let number: IntegerFormatStyle<Int> = .number.locale(style.locale)
            let lower = value.lowerBound.formatted(number)
            let upper = value.upperBound.formatted(number)
            let amount = if value.count == 1 {
                upper
            } else {
                String(localized: "\(lower)–\(upper)", bundle: .module, locale: style.locale)
            }

            var attributed = AttributedString(localized: "\(amount) psi", bundle: .module, locale: style.locale)
            attributed.psiCost = value
            return attributed
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var new = self
            new.style = style.locale(locale)
            return new
        }
    }

    /// Returns an equivalent attributed format style.
    var attributed: Attributed {
        Attributed(style: self)
    }

    /// Formats a value, using this style.
    func format(_ value: ClosedRange<Int>) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == PsiCostFormatStyle {
    /// Returns a format style to format a cost in psi points.
    static var psiCost: Self {
        Self()
    }
}
