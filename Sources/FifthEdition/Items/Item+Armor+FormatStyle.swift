//
//  Item+Armor+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Item.Armor {
    /// Converts between ``Item/Armor`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Item.Armor(armorClass: 14, category: .medium)
    ///     .formatted(.itemArmor)
    /// // "14 + Dex modifier (max 2)"
    ///
    /// Item.Armor(special: "11 + your Dexterity and Wisdom modifiers")
    ///     .formatted(.itemArmor)
    /// // "11 + your Dexterity and Wisdom modifiers"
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

public extension Item.Armor.FormatStyle {
    /// Converts between ``Item/Armor`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Item.Armor.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Item.Armor) -> AttributedString {
            var attributed = switch (value.armorClass, value.special) {
            case let (armorClass?, special?):
                AttributedString(
                    localized: "\(format(armorClass, of: value)), \(special)",
                    bundle: .module,
                    locale: style.locale,
                )
            case let (armorClass?, nil): format(armorClass, of: value)
            case let (nil, special?): AttributedString(special)
            case (nil, nil): AttributedString()
            }

            attributed.itemArmor = value
            return attributed
        }

        /// Formats an Armor Class, with the part of the wearer's Dexterity modifier that adds to it.
        /// - Parameters:
        ///   - armorClass: Armor Class to format.
        ///   - armor: Armor that gives it.
        /// - Returns: The formatted Armor Class.
        private func format(_ armorClass: Int, of armor: Item.Armor) -> AttributedString {
            let number = switch armor.category {
            case .shield:
                // A shield adds to the Armor Class of the armor that is worn with it.
                armorClass.formatted(.number.sign(strategy: .always()).locale(style.locale))
            case .light, .medium, .heavy, nil:
                armorClass.formatted(.number.locale(style.locale))
            }
            return switch armor.dexterityBonus {
            case .nothing:
                AttributedString(number)
            case let .maximum(maximum):
                AttributedString(
                    localized: "\(number) + Dex modifier (max \(maximum.formatted(.number.locale(style.locale))))",
                    bundle: .module,
                    locale: style.locale,
                )
            case .unlimited:
                AttributedString(localized: "\(number) + Dex modifier", bundle: .module, locale: style.locale)
            }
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
    func format(_ value: Item.Armor) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Item.Armor.FormatStyle {
    /// Returns a format style to format the Armor Class that an item gives.
    static var itemArmor: Self {
        Self()
    }
}
