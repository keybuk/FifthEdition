//
//  Recipe+Servings+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

public extension Recipe.Servings {
    /// Converts between ``Recipe/Servings`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Recipe.Servings(4...6, note: "as a snack")
    ///     .formatted(.recipeServings)
    /// // "4 to 6 as a snack"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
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

    /// Returns a formatted value.
    func formatted() -> String {
        formatted(FormatStyle())
    }

    /// Returns a value formatted using the specified style.
    func formatted<S: Foundation.FormatStyle>(_ style: S) -> S.FormatOutput where S.FormatInput == Self {
        style.format(self)
    }
}

public extension Recipe.Servings.FormatStyle {
    /// Converts between ``Recipe/Servings`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Recipe.Servings.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Recipe.Servings) -> AttributedString {
            let lower = style.number(for: value.count.lowerBound)
            let upper = style.number(for: value.count.upperBound)
            var attributed = if value.count.lowerBound == value.count.upperBound {
                AttributedString(upper)
            } else {
                AttributedString(localized: "\(lower) to \(upper)", bundle: .module, locale: style.locale)
            }

            if let note = value.note, let text = AttributedString(entry: note, locale: style.locale) {
                attributed = AttributedString(
                    localized: "\(attributed) \(text)",
                    bundle: .module,
                    locale: style.locale,
                )
            }

            attributed.recipeServings = value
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
    func format(_ value: Recipe.Servings) -> String {
        String(attributed.format(value).characters)
    }

    /// Returns the text of a number of people.
    /// - Parameter count: Number of people, which needn't be whole.
    private func number(for count: Double) -> String {
        count.formattedWithFraction(locale: locale)
            ?? count.formatted(.number.precision(.fractionLength(0...2)).locale(locale))
    }
}

public extension FormatStyle where Self == Recipe.Servings.FormatStyle {
    /// Returns a format style to format how many people a recipe serves.
    static var recipeServings: Self {
        Self()
    }
}
