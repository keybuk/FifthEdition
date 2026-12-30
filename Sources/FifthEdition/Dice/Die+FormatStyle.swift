//
//  Die+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation

public extension Die {
    /// Converts between ``Die`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// Die.d8
        ///     .formatted(.die(case: .uppercased))
        /// // "D8"
        ///
        /// Die.d8
        ///     .formatted(.die(case: .lowercased))
        /// // "d8"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Use uppercase, as for the hit point die of a class in 2024 books.
            case uppercased

            /// Use lowercase, as in dice notation, and throughout 2014 books.
            case lowercased
        }

        /// How to capitalize the formatted value.
        public var `case`: Case

        /// The locale of the format style.
        public var locale: Locale

        /// Roll made with the die, set as the `roll` attribute of the attributed text.
        public var roll: MarkupRoll?

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the formatted value.
        ///   - roll: Roll made with the die, set as the `roll` attribute of the attributed text.
        ///   - locale: The locale of the format style.
        public init(case: Case = .lowercased, roll: MarkupRoll? = nil, locale: Locale = .autoupdatingCurrent) {
            self.case = `case`
            self.roll = roll
            self.locale = locale
        }

        /// Formats a value, using this style.
        public func format(_ value: Die) -> String {
            String(attributed.format(value).characters)
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var new = self
            new.locale = locale
            return new
        }

        /// Returns an equivalent attributed format style.
        public var attributed: Attributed {
            Attributed(style: self)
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

public extension Die.FormatStyle {
    /// Converts between ``Die`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Die.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Die) -> AttributedString {
            var attributed = switch style.case {
            case .uppercased:
                AttributedString(
                    localized: "D\(value.sides, format: .number.attributed)",
                    bundle: .module,
                    locale: style.locale,
                )
            case .lowercased:
                AttributedString(
                    localized: "d\(value.sides, format: .number.attributed)",
                    bundle: .module,
                    locale: style.locale,
                )
            }
            attributed.die = value

            if let roll = style.roll {
                attributed.roll = roll
            }

            return attributed
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var new = self
            new.style = style.locale(locale)
            return new
        }
    }
}

public extension FormatStyle where Self == Die.FormatStyle {
    /// Returns a format style to format a die.
    static var die: Self {
        Self()
    }

    /// Returns a format style to format a die.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    ///   - roll: Roll made with the die, set as the `roll` attribute of the attributed text.
    /// - Returns: Format style.
    static func die(case: Self.Case, roll: MarkupRoll? = nil) -> Self {
        Self(case: `case`, roll: roll)
    }
}
