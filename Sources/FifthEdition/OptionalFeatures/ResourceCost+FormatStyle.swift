//
//  ResourceCost+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension ResourceCost {
    /// Converts between ``ResourceCost`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// ResourceCost("Sorcery Point", amount: 2...2)
    ///     .formatted(.resourceCost)
    /// // "2 Sorcery Points"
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

public extension ResourceCost.FormatStyle {
    /// Converts between ``ResourceCost`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: ResourceCost.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: ResourceCost) -> AttributedString {
            let number: IntegerFormatStyle<Int> = .number.locale(style.locale)
            let lower = value.amount.lowerBound.formatted(number)
            let upper = value.amount.upperBound.formatted(number)
            let amount = if value.amount.count == 1 {
                upper
            } else {
                String(localized: "\(lower)–\(upper)", bundle: .module, locale: style.locale)
            }

            // Resources are English game terms, whose plurals are not localized.
            let name: String = if value.amount == 1...1 {
                value.name
            } else if value.name.hasSuffix("Die") {
                String(value.name.dropLast(3)) + "Dice"
            } else {
                value.name + "s"
            }

            var attributed = AttributedString(localized: "\(amount) \(name)", bundle: .module, locale: style.locale)
            attributed.resourceCost = value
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
    func format(_ value: ResourceCost) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == ResourceCost.FormatStyle {
    /// Returns a format style to format the cost of a feature.
    static var resourceCost: Self {
        Self()
    }
}
