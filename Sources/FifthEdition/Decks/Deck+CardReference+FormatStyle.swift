//
//  Deck+CardReference+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

public extension Deck.CardReference {
    /// Converts between ``Deck/CardReference`` values and their textual representations.
    ///
    /// The card is formatted as its name, and the number of copies when there is more than one. The attributed text of
    /// the name refers to the card in the same way as a tag in inline markup, see <doc:Markup>.
    ///
    /// For example:
    /// ```swift
    /// Deck.CardReference("Sun|Deck of Many Things|DMG")
    ///     .formatted(.cardReference)
    /// // "Sun"
    ///
    /// Deck.CardReference("Potion of Healing|Magic Item Cards|DIP", count: 6)
    ///     .formatted(.cardReference)
    /// // "Potion of Healing ×6"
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

public extension Deck.CardReference.FormatStyle {
    /// Converts between ``Deck/CardReference`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Deck.CardReference.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Deck.CardReference) -> AttributedString {
            let identifier = value.identifier
            var name = AttributedString(identifier.name)
            name.reference = .card(name: identifier.name, set: identifier.set, source: identifier.source)
            guard value.count != 1 else { return name }

            let count = value.count.formatted(.number.locale(style.locale))
            return AttributedString(localized: "\(name) ×\(count)", bundle: .module, locale: style.locale)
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
    func format(_ value: Deck.CardReference) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Deck.CardReference.FormatStyle {
    /// Returns a format style to format a card of a deck.
    static var cardReference: Self {
        Self()
    }
}
