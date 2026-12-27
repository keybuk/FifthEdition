//
//  Card+Value+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

public extension Card.Value {
    /// Converts between ``Card/Value`` values and their textual representations.
    ///
    /// A value is formatted as its name, or as its number in words when it doesn't have one.
    ///
    /// For example:
    /// ```swift
    /// Card.Value(1, name: "Ace")
    ///     .formatted(.cardValue)
    /// // "Ace"
    ///
    /// Card.Value(7)
    ///     .formatted(.cardValue)
    /// // "Seven"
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

public extension Card.Value.FormatStyle {
    /// Converts between ``Card/Value`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Card.Value.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Card.Value) -> AttributedString {
            let name: String
            if let valueName = value.name {
                name = valueName
            } else {
                // The number is part of an English game term, so it isn't localized either.
                let formatter = NumberFormatter()
                formatter.numberStyle = .spellOut
                formatter.locale = Locale(identifier: "en_US")
                name = formatter.string(from: value.number as NSNumber) ?? String(value.number)
            }

            // Capitalization of English game term not localized.
            var attributed = AttributedString(name.capitalized)
            attributed.cardValue = value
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
    func format(_ value: Card.Value) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Card.Value.FormatStyle {
    /// Returns a format style to format the value of a card.
    static var cardValue: Self {
        Self()
    }
}
