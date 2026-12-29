//
//  PrimaryAbilityFormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

/// Converts between the primary abilities of a class and their textual representations.
///
/// The value holds alternatives, each of which may need more than one ability, as in
/// ``CharacterClass/primaryAbility``.
///
/// For example:
/// ```swift
/// CharacterClass(name: "Fighter", ..., primaryAbility: [[.strength], [.dexterity]], ...)
///     .primaryAbility
///     .formatted(.primaryAbility)
/// // "Strength or Dexterity"
///
/// CharacterClass(name: "Monk", ..., primaryAbility: [[.dexterity, .wisdom]], ...)
///     .primaryAbility
///     .formatted(.primaryAbility)
/// // "Dexterity and Wisdom"
/// ```
public struct PrimaryAbilityFormatStyle: FormatStyle, Sendable {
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

public extension PrimaryAbilityFormatStyle {
    /// Converts between the primary abilities of a class and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: PrimaryAbilityFormatStyle

        /// Formats a value, using this style.
        public func format(_ value: [Set<Ability>]) -> AttributedString {
            value
                .map { abilities in
                    abilities.formatted(
                        .abilities(memberStyle: style.abilityStyle).attributed.locale(style.locale),
                    )
                }
                .formatted(.list(type: .or).locale(style.locale))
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
    func format(_ value: [Set<Ability>]) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == PrimaryAbilityFormatStyle {
    /// Returns a format style to format the primary abilities of a class.
    static var primaryAbility: Self {
        Self()
    }
}
