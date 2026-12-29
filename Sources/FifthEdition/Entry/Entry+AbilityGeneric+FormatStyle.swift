//
//  Entry+AbilityGeneric+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation

public extension Entry.AbilityGeneric {
    /// Converts between ``Entry/AbilityGeneric`` values and their textual representations.
    ///
    /// A formula is formatted as one line, with its name in bold. For example:
    /// ```swift
    /// Entry.AbilityGeneric(name: "Miles per hour", entry: "Speed ÷ 10")
    ///     .formatted(.abilityGeneric)
    /// // "Miles per hour = Speed ÷ 10"
    ///
    /// Entry.AbilityGeneric(name: "Initiative", entry: "10 +", attributes: [.dexterity])
    ///     .formatted(.abilityGeneric)
    /// // "Initiative = 10 + Dexterity modifier"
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

public extension Entry.AbilityGeneric.FormatStyle {
    /// Converts between ``Entry/AbilityGeneric`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Entry.AbilityGeneric.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Entry.AbilityGeneric) -> AttributedString {
            var formula = value.entry.formatted(.markup.attributed.locale(style.locale))

            if !value.attributes.isEmpty {
                let attributes = value.attributes.formatted(
                    .list(memberStyle: style.abilityStyle.attributed, type: .or).locale(style.locale),
                )
                let modifier = if value.attributes.count > 1 {
                    AttributedString(
                        localized: "\(attributes) modifier (your choice)",
                        bundle: .module,
                        locale: style.locale,
                    )
                } else {
                    AttributedString(localized: "\(attributes) modifier", bundle: .module, locale: style.locale)
                }
                formula = AttributedString(localized: "\(formula) \(modifier)", bundle: .module, locale: style.locale)
            }

            if var name = value.name?.formatted(.markup.attributed.locale(style.locale)) {
                name.inlinePresentationIntent = .stronglyEmphasized
                formula = AttributedString(localized: "\(name) = \(formula)", bundle: .module, locale: style.locale)
            }

            formula.abilityGeneric = value
            return formula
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
    func format(_ value: Entry.AbilityGeneric) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Entry.AbilityGeneric.FormatStyle {
    /// Returns a format style to format a generic ability formula.
    static var abilityGeneric: Self {
        Self()
    }

    /// Returns a format style to format a generic ability formula.
    ///
    /// - Parameter abilityStyle: Format style to use for each ability.
    /// - Returns: Format style.
    static func abilityGeneric(abilityStyle: Ability.FormatStyle) -> Self {
        Self(abilityStyle: abilityStyle)
    }
}
