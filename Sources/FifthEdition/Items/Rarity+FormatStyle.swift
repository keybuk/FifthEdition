//
//  Rarity+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Rarity {
    /// Converts between ``Rarity`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Rarity.veryRare
    ///     .formatted(.rarity())
    /// // "Very Rare"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// Rarity.veryRare
        ///     .formatted(.rarity(case: .capitalized))
        /// // "Very Rare"
        ///
        /// Rarity.veryRare
        ///     .formatted(.rarity(case: .lowercased))
        /// // "very rare"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word, as in 2024 books.
            case capitalized

            /// Use lowercase, as in 2014 books.
            case lowercased
        }

        /// How to capitalize the formatted value.
        public var `case`: Case

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the formatted value.
        ///   - locale: The locale of the format style.
        public init(case: Case = .capitalized, locale: Locale = .autoupdatingCurrent) {
            self.case = `case`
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

public extension Rarity.FormatStyle {
    /// Converts between ``Rarity`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Rarity.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Rarity) -> AttributedString {
            // Capitalization of English game term not localized.
            var attributed = switch (value, style.case) {
            case (.varies, .capitalized): AttributedString(
                    localized: "Rarity Varies",
                    bundle: .module,
                    locale: style.locale,
                )
            case (.varies, .lowercased): AttributedString(
                    localized: "rarity varies",
                    bundle: .module,
                    locale: style.locale,
                )
            case (_, .capitalized): AttributedString(value.rawValue.capitalized)
            case (_, .lowercased): AttributedString(value.rawValue)
            }

            attributed.rarity = value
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
    func format(_ value: Rarity) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Rarity.FormatStyle {
    /// Returns a format style to format the rarity of an item.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    /// - Returns: Format style.
    static func rarity(case: Self.Case = .capitalized) -> Self {
        Self(case: `case`)
    }
}
