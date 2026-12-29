//
//  Entry+AbilityFormula+Attribute+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation

public extension Entry.AbilityFormula.Attribute {
    /// Converts between ``Entry/AbilityFormula/Attribute`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Entry.AbilityFormula.Attribute.charisma
    ///     .formatted(.formulaAttribute())
    /// // "Charisma"
    ///
    /// Entry.AbilityFormula.Attribute.spellcasting
    ///     .formatted(.formulaAttribute())
    /// // "spellcasting ability"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// Format style to use for an attribute that is one of the six abilities.
        public var abilityStyle: Ability.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - abilityStyle: Format style to use for an attribute that is one of the six abilities.
        ///   - locale: The locale of the format style.
        public init(abilityStyle: Ability.FormatStyle = .ability(), locale: Locale = .autoupdatingCurrent) {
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

public extension Entry.AbilityFormula.Attribute.FormatStyle {
    /// Converts between ``Entry/AbilityFormula/Attribute`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Entry.AbilityFormula.Attribute.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Entry.AbilityFormula.Attribute) -> AttributedString {
            if let ability = value.ability {
                ability.formatted(style.abilityStyle.attributed.locale(style.locale))
            } else if value == .spellcasting {
                AttributedString(localized: "spellcasting ability", bundle: .module, locale: style.locale)
            } else {
                AttributedString(value.rawValue)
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
    func format(_ value: Entry.AbilityFormula.Attribute) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Entry.AbilityFormula.Attribute.FormatStyle {
    /// Returns a format style to format an attribute of an ability formula.
    ///
    /// - Parameter abilityStyle: Format style to use for an attribute that is one of the six abilities.
    /// - Returns: Format style.
    static func formulaAttribute(abilityStyle: Ability.FormatStyle = .ability()) -> Self {
        Self(abilityStyle: abilityStyle)
    }
}
