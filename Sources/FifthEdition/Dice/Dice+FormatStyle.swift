//
//  Dice+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/26/26.
//

import Foundation

public extension Dice {
    /// Converts between ``Dice`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// The locale of the format style.
        public var locale: Locale

        public init(locale: Locale = .autoupdatingCurrent) {
            self.locale = locale
        }

        /// Formats a value, using this style.
        public func format(_ value: Dice) -> String {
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

public extension Dice.FormatStyle {
    /// Converts between ``Dice`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Dice.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Dice) -> AttributedString {
            var attributed = switch value {
            case let .dice(die, count):
                AttributedString(
                    localized: """
                    \(count, format: .group(style: self, type: count.isFixed ? .none : .parens).locale(style.locale))\
                    \(die, format: .die.attributed)
                    """,
                    bundle: .module,
                    locale: style.locale,
                )
            case let .fixed(number):
                number.formatted(.number.locale(style.locale).attributed)
            case let .operation(.add, lhs, rhs):
                AttributedString(
                    localized: """
                    \(format(lhs)) + \
                    \(rhs, format: .group(style: self, type: rhs.isOperation ? .parens : .none).locale(style.locale))
                    """,
                    bundle: .module,
                    locale: style.locale,
                )
            case let .operation(.subtract, lhs, rhs):
                AttributedString(
                    localized: """
                    \(format(lhs)) - \
                    \(rhs, format: .group(style: self, type: rhs.isOperation ? .parens : .none).locale(style.locale))
                    """,
                    bundle: .module,
                    locale: style.locale,
                )
            }

            attributed.dice = value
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

public extension FormatStyle where Self == Dice.FormatStyle {
    /// Returns a format style to format a dice notation.
    static var dice: Self {
        Self()
    }
}
