//
//  Creature+SavingThrows+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

import Foundation

public extension Creature.SavingThrows {
    /// Converts between ``Creature/SavingThrows`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to format the ability.
        public var ability: Ability.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - style: How to format the ability.
        ///   - locale: The locale of the format style.
        public init(style: Ability.FormatStyle, locale: Locale = .autoupdatingCurrent) {
            ability = style
            self.locale = locale
        }

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the formatted value.
        ///   - width: Width of the formatted value.
        ///   - locale: The locale of the format style.
        public init(case: Ability.FormatStyle.Case = .capitalized,
                    width: Ability.FormatStyle.Width = .short,
                    locale: Locale = .autoupdatingCurrent)
        {
            ability = Ability.FormatStyle(case: `case`, width: width)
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

public extension Creature.SavingThrows.FormatStyle {
    /// Converts between ``Creature/SavingThrows`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Creature.SavingThrows.FormatStyle

        /// Formats a value, using this style.
        ///
        /// The text of each modifier that is a number has the `roll` attribute, holding the saving throw to roll.
        public func format(_ value: Creature.SavingThrows) -> AttributedString {
            var attributedSavingThrows = value.savingThrows
                .sorted { $0.key < $1.key }
                .map { ability, abilityModifier in
                    let roll = MarkupRoll.savingThrow(ability: ability, modifier: abilityModifier, name: nil)
                    return AttributedString(
                        localized: "\(ability, format: style.ability.attributed) \(abilityModifier, format: .abilityModifier(roll: roll).attributed)",
                        bundle: .module,
                        locale: style.locale,
                    )
                }

            // Special rules that are text; any other entry is left for a view to display.
            if let special = value.special.flatMap({ AttributedString(entry: $0, locale: style.locale) }) {
                attributedSavingThrows.append(special)
            }

            var attributed = attributedSavingThrows.formatted(.list(type: .and, width: .narrow).locale(style.locale))
            attributed.creature.savingThrows = value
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
    func format(_ value: Creature.SavingThrows) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Creature.SavingThrows.FormatStyle {
    /// Returns a format style to format saving throws.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted ability.
    ///   - width: Width of the formatted ability.
    /// - Returns: Formatted value.
    static func savingThrows(case: Ability.FormatStyle.Case = .capitalized,
                             width: Ability.FormatStyle.Width = .short)
        -> Self
    {
        Self(style: Ability.FormatStyle(case: `case`, width: width))
    }
}
