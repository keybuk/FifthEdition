//
//  Entry+Bonus+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation

public extension Entry.Bonus {
    /// Converts between ``Entry/Bonus`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// What the bonus is added to.
        ///
        /// For example:
        /// ```swift
        /// Entry.Bonus(value: 10)
        ///     .formatted(.bonus)
        /// // "+10"
        ///
        /// Entry.Bonus(value: 10)
        ///     .formatted(.bonusSpeed)
        /// // "+10 ft."
        /// ```
        public enum Kind: String, CaseIterable, Codable, Sendable {
            /// Bonus to a number, as in the Rage Damage of a Barbarian.
            case number

            /// Bonus to a speed in feet, as in the Unarmored Movement of a Monk, with a dash for no bonus.
            case speed
        }

        /// What the bonus is added to.
        public var kind: Kind

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - kind: What the bonus is added to.
        ///   - locale: The locale of the format style.
        public init(kind: Kind, locale: Locale = .autoupdatingCurrent) {
            self.kind = kind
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

public extension Entry.Bonus.FormatStyle {
    /// Converts between ``Entry/Bonus`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Entry.Bonus.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Entry.Bonus) -> AttributedString {
            let number = value.value.formatted(.number.sign(strategy: .always()).locale(style.locale).attributed)

            var attributed = switch (style.kind, value.value) {
            case (.number, _):
                number
            case (.speed, 0):
                AttributedString(localized: "—", bundle: .module, locale: style.locale)
            case (.speed, _):
                AttributedString(localized: "\(number) ft.", bundle: .module, locale: style.locale)
            }
            attributed.bonus = value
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
    func format(_ value: Entry.Bonus) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Entry.Bonus.FormatStyle {
    /// Returns a format style to format a bonus to a number.
    static var bonus: Self {
        Self(kind: .number)
    }

    /// Returns a format style to format a bonus to a speed.
    static var bonusSpeed: Self {
        Self(kind: .speed)
    }
}
