//
//  CharacterClass+Requirements+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

public extension CharacterClass.Requirements {
    /// Converts between ``CharacterClass/Requirements`` values and their textual representations.
    ///
    /// Only the ability scores are formatted. The ``CharacterClass/Requirements/entries`` are for a view to display.
    ///
    /// For example:
    /// ```swift
    /// CharacterClass.Requirements(alternatives: [[.strength: 13, .dexterity: 13]])
    ///     .formatted(.classRequirements)
    /// // "Strength 13 or Dexterity 13"
    ///
    /// CharacterClass.Requirements(abilities: [.dexterity: 13, .wisdom: 13])
    ///     .formatted(.classRequirements)
    /// // "Dexterity 13 and Wisdom 13"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// Format style to use for each ability.
        public var abilityStyle: Ability.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - abilityStyle: Format style to use for each ability.
        ///   - locale: The locale of the format style.
        public init(abilityStyle: Ability.FormatStyle = Ability.FormatStyle(), locale: Locale = .autoupdatingCurrent) {
            self.abilityStyle = abilityStyle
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

public extension CharacterClass.Requirements.FormatStyle {
    /// Converts between ``CharacterClass/Requirements`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: CharacterClass.Requirements.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: CharacterClass.Requirements) -> AttributedString {
            let alternatives = value.alternatives
                .map { style.scores($0).formatted(.list(type: .or).locale(style.locale)) }
            let abilities = style.scores(value.abilities).formatted(.list(type: .and).locale(style.locale))

            let separator = AttributedString(localized: "; ", bundle: .module, locale: style.locale)
            let parts = value.abilities.isEmpty ? alternatives : alternatives + [abilities]
            return parts.dropFirst().reduce(parts.first ?? AttributedString()) { $0 + separator + $1 }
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
    func format(_ value: CharacterClass.Requirements) -> String {
        String(attributed.format(value).characters)
    }
}

private extension CharacterClass.Requirements.FormatStyle {
    /// Formats ability scores.
    /// - Parameter abilities: Lowest score of each ability.
    /// - Returns: Each ability with its score, in the order that stat blocks print them.
    func scores(_ abilities: [Ability: Int]) -> [AttributedString] {
        abilities
            .sorted { $0.key < $1.key }
            .map { ability, score in
                AttributedString(
                    localized: "\(ability, format: abilityStyle.attributed) \(score, format: .number.attributed)",
                    bundle: .module,
                    locale: locale,
                )
            }
    }
}

public extension FormatStyle where Self == CharacterClass.Requirements.FormatStyle {
    /// Returns a format style to format the requirements of a class.
    static var classRequirements: Self {
        Self()
    }
}
