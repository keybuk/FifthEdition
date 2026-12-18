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

        /// Roll made with the dice, set as the `roll` attribute of the attributed text.
        public var roll: MarkupRoll?

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - roll: Roll made with the dice, set as the `roll` attribute of the attributed text.
        ///   - locale: The locale of the format style.
        public init(roll: MarkupRoll? = nil, locale: Locale = .autoupdatingCurrent) {
            self.roll = roll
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
            case let .dice(die, count, nil):
                AttributedString(
                    localized: """
                    \(count, format: .group(style: self, type: count.isFixed ? .none : .parens).locale(style.locale))\
                    \(die, format: .die.attributed)
                    """,
                    bundle: .module,
                    locale: style.locale,
                )
            case let .dice(die, count, selection?):
                AttributedString(
                    localized: """
                    \(count, format: .group(style: self, type: count.isFixed ? .none : .parens).locale(style.locale))\
                    \(die, format: .die.attributed)\(suffix(selection))
                    """,
                    bundle: .module,
                    locale: style.locale,
                )
            case let .function(.ceiling, value):
                AttributedString(localized: "ceil(\(format(value)))", bundle: .module, locale: style.locale)
            case let .function(.floor, value):
                AttributedString(localized: "floor(\(format(value)))", bundle: .module, locale: style.locale)
            case let .function(.round, value):
                AttributedString(localized: "round(\(format(value)))", bundle: .module, locale: style.locale)
            case let .fixed(number):
                number.formatted(.number.locale(style.locale).attributed)
            case let .operation(operation, lhs, rhs):
                format(
                    operation,
                    lhs.formatted(
                        .group(style: self, type: lhs.precedence < value.precedence ? .parens : .none)
                            .locale(style.locale),
                    ),
                    rhs.formatted(
                        .group(style: self, type: rhs.precedence <= value.precedence ? .parens : .none)
                            .locale(style.locale),
                    ),
                )
            case .variable(.proficiencyBonus):
                AttributedString(localized: "PB", bundle: .module, locale: style.locale)
            case let .variable(.prompt(prompt)):
                AttributedString(prompt.title)
            case .variable(.spellcastingModifier):
                AttributedString(localized: "your spellcasting modifier", bundle: .module, locale: style.locale)
            case .variable(.summonClassLevel):
                AttributedString(localized: "your class level", bundle: .module, locale: style.locale)
            case .variable(.summonSpellLevel):
                AttributedString(localized: "the spell's level", bundle: .module, locale: style.locale)
            }

            attributed.dice = value

            if let roll = style.roll {
                attributed.roll = roll
            }

            return attributed
        }

        /// Formats an operation on two formatted values.
        /// - Parameters:
        ///   - operation: Operation to format.
        ///   - lhs: Formatted value on the left-hand side of the operation.
        ///   - rhs: Formatted value on the right-hand side of the operation.
        /// - Returns: The formatted operation.
        private func format(
            _ operation: Dice.Operation,
            _ lhs: AttributedString,
            _ rhs: AttributedString,
        ) -> AttributedString {
            switch operation {
            case .add: AttributedString(localized: "\(lhs) + \(rhs)", bundle: .module, locale: style.locale)
            case .subtract: AttributedString(localized: "\(lhs) - \(rhs)", bundle: .module, locale: style.locale)
            case .multiply: AttributedString(localized: "\(lhs) × \(rhs)", bundle: .module, locale: style.locale)
            case .divide: AttributedString(localized: "\(lhs) ÷ \(rhs)", bundle: .module, locale: style.locale)
            }
        }

        /// Formats a selection of the dice rolled.
        private func suffix(_ selection: Dice.Selection) -> AttributedString {
            switch selection {
            case let .dropHighest(count):
                AttributedString(
                    localized: "dh\(count, format: .number.locale(style.locale).attributed)",
                    bundle: .module,
                    locale: style.locale,
                )
            case let .dropLowest(count):
                AttributedString(
                    localized: "dl\(count, format: .number.locale(style.locale).attributed)",
                    bundle: .module,
                    locale: style.locale,
                )
            case let .keepHighest(count):
                AttributedString(
                    localized: "kh\(count, format: .number.locale(style.locale).attributed)",
                    bundle: .module,
                    locale: style.locale,
                )
            case let .keepLowest(count):
                AttributedString(
                    localized: "kl\(count, format: .number.locale(style.locale).attributed)",
                    bundle: .module,
                    locale: style.locale,
                )
            }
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

    /// Returns a format style to format a dice notation that a roll is made with.
    ///
    /// - Parameter roll: Roll made with the dice, set as the `roll` attribute of the attributed text.
    /// - Returns: Format style.
    static func dice(roll: MarkupRoll?) -> Self {
        Self(roll: roll)
    }
}
