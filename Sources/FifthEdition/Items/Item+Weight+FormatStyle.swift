//
//  Item+Weight+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Item.Weight {
    /// Converts between ``Item/Weight`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Item.Weight.pounds(1.5)
    ///     .formatted(.itemWeight)
    /// // "1½ lb."
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - locale: The locale of the format style.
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

public extension Item.Weight.FormatStyle {
    /// Converts between ``Item/Weight`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Item.Weight.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Item.Weight) -> AttributedString {
            let number: FloatingPointFormatStyle<Double> = .number.locale(style.locale)
            var attributed = switch value {
            case let .multiple(multiplier):
                AttributedString(
                    localized: "base weight ×\(multiplier.formatted(number))",
                    bundle: .module,
                    locale: style.locale,
                )
            case let .pounds(pounds, note: _):
                // A small weight that isn't a simple fraction of a pound is easier to read in ounces.
                if let weight = pounds.formattedWithFraction(locale: style.locale) {
                    AttributedString(localized: "\(weight) lb.", bundle: .module, locale: style.locale)
                } else if pounds < 1 {
                    AttributedString(
                        localized: "\((pounds * 16).formatted(number)) oz.",
                        bundle: .module,
                        locale: style.locale,
                    )
                } else {
                    AttributedString(
                        localized: "\(pounds.formatted(number)) lb.",
                        bundle: .module,
                        locale: style.locale,
                    )
                }
            }
            if case let .pounds(_, note: note?) = value {
                attributed += AttributedString(" \(note)")
            }

            attributed.itemWeight = value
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
    func format(_ value: Item.Weight) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Item.Weight.FormatStyle {
    /// Returns a format style to format what an item weighs.
    static var itemWeight: Self {
        Self()
    }
}
