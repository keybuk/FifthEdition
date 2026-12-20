//
//  Spellcasting+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation

public extension Spellcasting.Casting {
    /// Converts between ``Spellcasting/Casting`` values and their textual representations.
    ///
    /// The formatted value is the heading under which a stat block shows the spells, without its trailing colon. How
    /// often spells can be cast is only part of that, so the style is created for the ``Spellcasting/List`` the
    /// casting is in:
    /// ```swift
    /// Spellcasting.Casting.uses(3, each: true).formatted(.casting(in: .daily))
    /// // "3/day each"
    /// Spellcasting.Casting.slots(level: 1...1, slots: 4).formatted(.casting(in: .spells))
    /// // "1st level (4 slots)"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// List that the casting is in.
        public var list: Spellcasting.List

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - list: List that the casting is in.
        ///   - locale: The locale of the format style.
        public init(list: Spellcasting.List, locale: Locale = .autoupdatingCurrent) {
            self.list = list
            self.locale = locale
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var new = self
            new.locale = locale
            return new
        }
    }

    /// Returns a value formatted using the specified style.
    func formatted<S: Foundation.FormatStyle>(_ style: S) -> S.FormatOutput where S.FormatInput == Self {
        style.format(self)
    }
}

public extension Spellcasting.Casting.FormatStyle {
    /// Converts between ``Spellcasting/Casting`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Spellcasting.Casting.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Spellcasting.Casting) -> AttributedString {
            switch value {
            case .always:
                always()
            case let .recharge(range):
                recharge(range)
            case let .slots(level, slots):
                self.slots(level: level, slots: slots)
            case let .uses(count, each):
                uses(count, each: each)
            }
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var new = self
            new.style = style.locale(locale)
            return new
        }

        /// Returns the heading for spells that can be cast without a limit.
        private func always() -> AttributedString {
            switch style.list {
            case .constant:
                AttributedString(localized: "Constant", bundle: .module, locale: style.locale)
            case .ritual:
                AttributedString(localized: "Rituals", bundle: .module, locale: style.locale)
            default:
                AttributedString(localized: "At will", bundle: .module, locale: style.locale)
            }
        }

        /// Returns the ordinal form of a spell level.
        /// - Parameter level: Level of spell.
        /// - Returns: Localized text such as "3rd".
        private func ordinal(_ level: Int) -> String {
            let formatter = NumberFormatter()
            formatter.numberStyle = .ordinal
            formatter.locale = style.locale
            return formatter.string(from: level as NSNumber) ?? "\(level)"
        }

        /// Returns the heading for spells that can be cast again after a recharge roll.
        /// - Parameter range: Range of the d6 roll that recharges the spells.
        private func recharge(_ range: ClosedRange<Int>) -> AttributedString {
            if range.lowerBound == range.upperBound {
                return AttributedString(localized: "Recharge \(range.lowerBound, format: .number.attributed)",
                                        bundle: .module,
                                        locale: style.locale)
            }

            return AttributedString(
                localized: "Recharge \(range.lowerBound, format: .number.attributed)\u{2013}\(range.upperBound, format: .number.attributed)",
                bundle: .module,
                locale: style.locale,
            )
        }

        /// Returns the heading for spells that are cast using spell slots.
        /// - Parameters:
        ///   - level: Range of slot levels that can be used.
        ///   - slots: Number of slots, or zero when the spells can be cast at will.
        private func slots(level: ClosedRange<Int>, slots: Int) -> AttributedString {
            // Cantrips have no level to name, and spells of a range of levels name the level of the slots.
            let upper = ordinal(level.upperBound)
            let (name, uses) = if level.upperBound == 0 {
                (AttributedString(localized: "Cantrips", bundle: .module, locale: style.locale),
                 AttributedString(localized: "^[\(slots) slot](inflect: true)", bundle: .module, locale: style.locale))
            } else if level.lowerBound == level.upperBound {
                (AttributedString(localized: "\(upper) level", bundle: .module, locale: style.locale),
                 AttributedString(localized: "^[\(slots) slot](inflect: true)", bundle: .module, locale: style.locale))
            } else {
                (AttributedString(localized: "\(ordinal(level.lowerBound))-\(upper) level",
                                  bundle: .module,
                                  locale: style.locale),
                 AttributedString(localized: "^[\(slots) \(upper)-level slot](inflect: true)",
                                  bundle: .module,
                                  locale: style.locale))
            }

            if slots == 0 {
                return AttributedString(localized: "\(name) (at will)", bundle: .module, locale: style.locale)
            }

            return AttributedString(localized: "\(name) (\(uses))", bundle: .module, locale: style.locale)
        }

        /// Returns the heading for spells that can be cast a number of times.
        /// - Parameters:
        ///   - count: Number of times, charges, or legendary actions.
        ///   - each: Whether the number applies to each spell.
        private func uses(_ count: Int, each: Bool) -> AttributedString {
            let uses = switch style.list {
            case .charges:
                AttributedString(localized: "^[\(count) charge](inflect: true)", bundle: .module, locale: style.locale)
            case .legendary:
                AttributedString(localized: "^[\(count) legendary action](inflect: true)",
                                 bundle: .module,
                                 locale: style.locale)
            case .rest:
                AttributedString(localized: "\(count, format: .number.attributed)/rest",
                                 bundle: .module,
                                 locale: style.locale)
            case .longRest:
                AttributedString(localized: "\(count, format: .number.attributed)/long rest",
                                 bundle: .module,
                                 locale: style.locale)
            case .weekly:
                AttributedString(localized: "\(count, format: .number.attributed)/week",
                                 bundle: .module,
                                 locale: style.locale)
            case .monthly:
                AttributedString(localized: "\(count, format: .number.attributed)/month",
                                 bundle: .module,
                                 locale: style.locale)
            case .yearly:
                AttributedString(localized: "\(count, format: .number.attributed)/year",
                                 bundle: .module,
                                 locale: style.locale)
            default:
                AttributedString(localized: "\(count, format: .number.attributed)/day",
                                 bundle: .module,
                                 locale: style.locale)
            }

            if each {
                return AttributedString(localized: "\(uses) each", bundle: .module, locale: style.locale)
            }

            return uses
        }
    }

    /// Returns an equivalent attributed format style.
    var attributed: Attributed {
        Attributed(style: self)
    }

    /// Formats a value, using this style.
    func format(_ value: Spellcasting.Casting) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Spellcasting.Casting.FormatStyle {
    /// Returns a format style to format how often the spells in a list can be cast.
    /// - Parameter list: List that the casting is in.
    /// - Returns: Format style.
    static func casting(in list: Spellcasting.List) -> Self {
        Self(list: list)
    }
}
