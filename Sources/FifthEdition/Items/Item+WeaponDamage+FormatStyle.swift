//
//  Item+WeaponDamage+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Item.WeaponDamage {
    /// Converts between ``Item/WeaponDamage`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Item.WeaponDamage(roll: .dice(.d8), type: .slashing)
    ///     .formatted(.weaponDamage())
    /// // "1d8 Slashing"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// Item.WeaponDamage(roll: .dice(.d8), type: .slashing)
        ///     .formatted(.weaponDamage(case: .capitalized))
        /// // "1d8 Slashing"
        ///
        /// Item.WeaponDamage(roll: .dice(.d8), type: .slashing)
        ///     .formatted(.weaponDamage(case: .lowercased))
        /// // "1d8 slashing"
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

public extension Item.WeaponDamage.FormatStyle {
    /// Converts between ``Item/WeaponDamage`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Item.WeaponDamage.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Item.WeaponDamage) -> AttributedString {
            var attributed = AttributedString()
            if let roll = value.roll {
                let markupRoll = MarkupRoll.damage(.dice(roll), name: nil, type: value.type?.rawValue)
                attributed += roll.formatted(.dice(roll: markupRoll).attributed.locale(style.locale))
            }
            if let type = value.type {
                let typeStyle: Damage.FormatStyle = switch style.case {
                case .capitalized: .damage(case: .capitalized)
                case .lowercased: .damage(case: .lowercased)
                }
                if !attributed.characters.isEmpty { attributed += AttributedString(" ") }
                attributed += type.formatted(typeStyle.attributed.locale(style.locale))
            }

            attributed.weaponDamage = value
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
    func format(_ value: Item.WeaponDamage) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Item.WeaponDamage.FormatStyle {
    /// Returns a format style to format the damage that an item does.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    /// - Returns: Format style.
    static func weaponDamage(case: Self.Case = .capitalized) -> Self {
        Self(case: `case`)
    }
}
