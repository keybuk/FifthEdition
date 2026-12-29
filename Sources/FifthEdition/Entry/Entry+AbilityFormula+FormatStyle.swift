//
//  Entry+AbilityFormula+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation

public extension Entry.AbilityFormula {
    /// Converts between ``Entry/AbilityFormula`` values and their textual representations.
    ///
    /// A formula is formatted as one line, with its name in bold. For example:
    /// ```swift
    /// Entry.AbilityFormula(name: "Spell", attributes: [.charisma])
    ///     .formatted(.abilityDc())
    /// // "Spell save DC = 8 + Charisma modifier + Proficiency Bonus"
    ///
    /// Entry.AbilityFormula(name: "Melee", attributes: [.strength, .dexterity])
    ///     .formatted(.abilityAttackMod())
    /// // "Melee attack modifier = Strength or Dexterity modifier (your choice) + Proficiency Bonus"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize Proficiency Bonus.
        ///
        /// For example:
        /// ```swift
        /// Entry.AbilityFormula(name: "Spell", attributes: [.charisma])
        ///     .formatted(.abilityDc(case: .capitalized))
        /// // "Spell save DC = 8 + Charisma modifier + Proficiency Bonus"
        ///
        /// Entry.AbilityFormula(name: "Spell", attributes: [.charisma])
        ///     .formatted(.abilityDc(case: .lowercased))
        /// // "Spell save DC = 8 + Charisma modifier + proficiency bonus"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word, as in 2024 books.
            case capitalized

            /// Use lowercase, as in 2014 books.
            case lowercased
        }

        /// What the formula is for.
        ///
        /// For example:
        /// ```swift
        /// Entry.AbilityFormula(name: "Spell", attributes: [.charisma])
        ///     .formatted(.abilityDc())
        /// // "Spell save DC = 8 + Charisma modifier + Proficiency Bonus"
        ///
        /// Entry.AbilityFormula(name: "Spell", attributes: [.charisma])
        ///     .formatted(.abilityAttackMod())
        /// // "Spell attack modifier = Charisma modifier + Proficiency Bonus"
        /// ```
        public enum Kind: String, CaseIterable, Codable, Sendable {
            /// Modifier of an attack roll, as in ``Entry/abilityAttackMod(_:)``.
            case attackModifier

            /// Difficulty Class of a saving throw, as in ``Entry/abilityDc(_:)``.
            case difficultyClass
        }

        /// Order of the modifier and Proficiency Bonus.
        ///
        /// For example:
        /// ```swift
        /// Entry.AbilityFormula(name: "Spell", attributes: [.charisma])
        ///     .formatted(.abilityDc(order: .abilityFirst))
        /// // "Spell save DC = 8 + Charisma modifier + Proficiency Bonus"
        ///
        /// Entry.AbilityFormula(name: "Spell", attributes: [.charisma])
        ///     .formatted(.abilityDc(order: .proficiencyFirst))
        /// // "Spell save DC = 8 + Proficiency Bonus + Charisma modifier"
        /// ```
        public enum Order: String, CaseIterable, Codable, Sendable {
            /// Add the ability modifier first, as in 2024 books.
            case abilityFirst

            /// Add Proficiency Bonus first, as in 2014 books.
            case proficiencyFirst
        }

        /// Whether the formula is addressed to the reader.
        ///
        /// For example:
        /// ```swift
        /// Entry.AbilityFormula(name: "Spell", attributes: [.charisma])
        ///     .formatted(.abilityDc(possessive: .hidden))
        /// // "Spell save DC = 8 + Charisma modifier + Proficiency Bonus"
        ///
        /// Entry.AbilityFormula(name: "Spell", attributes: [.charisma])
        ///     .formatted(.abilityDc(possessive: .shown))
        /// // "Spell save DC = 8 + your Charisma modifier + your Proficiency Bonus"
        /// ```
        public enum Possessive: String, CaseIterable, Codable, Sendable {
            // The 2024 Player's Handbook is inconsistent: the formulas on page 238 have "your", and those on page 41
            // don't. Nothing in the data tells them apart, so the default leaves it out for both.

            /// Leave out "your", as when creating a character in the 2024 Player's Handbook.
            case hidden

            /// Write "your" before the modifier and Proficiency Bonus, as in 2014 books, and when casting spells in the
            /// 2024 Player's Handbook.
            case shown
        }

        /// How to capitalize Proficiency Bonus.
        public var `case`: Case

        /// What the formula is for.
        public var kind: Kind

        /// Order of the modifier and Proficiency Bonus.
        public var order: Order

        /// Whether the formula is addressed to the reader.
        public var possessive: Possessive

        /// Format style to use for each attribute.
        public var attributeStyle: Attribute.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - kind: What the formula is for.
        ///   - case: How to capitalize Proficiency Bonus.
        ///   - order: Order of the modifier and Proficiency Bonus.
        ///   - possessive: Whether the formula is addressed to the reader.
        ///   - attributeStyle: Format style to use for each attribute.
        ///   - locale: The locale of the format style.
        public init(
            kind: Kind,
            case: Case = .capitalized,
            order: Order = .abilityFirst,
            possessive: Possessive = .hidden,
            attributeStyle: Attribute.FormatStyle = .formulaAttribute(),
            locale: Locale = .autoupdatingCurrent,
        ) {
            self.kind = kind
            self.case = `case`
            self.order = order
            self.possessive = possessive
            self.attributeStyle = attributeStyle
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

public extension Entry.AbilityFormula.FormatStyle {
    /// Converts between ``Entry/AbilityFormula`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Entry.AbilityFormula.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Entry.AbilityFormula) -> AttributedString {
            let name = value.name?.formatted(.markup.attributed.locale(style.locale))
            var heading = switch (style.kind, name) {
            case let (.attackModifier, name?):
                AttributedString(localized: "\(name) attack modifier", bundle: .module, locale: style.locale)
            case (.attackModifier, nil):
                AttributedString(localized: "Attack modifier", bundle: .module, locale: style.locale)
            case let (.difficultyClass, name?):
                AttributedString(localized: "\(name) save DC", bundle: .module, locale: style.locale)
            case (.difficultyClass, nil):
                AttributedString(localized: "Save DC", bundle: .module, locale: style.locale)
            }
            heading.inlinePresentationIntent = .stronglyEmphasized

            let attributes = value.attributes.formatted(
                .list(memberStyle: style.attributeStyle.attributed, type: .or).locale(style.locale),
            )
            var ability = if value.attributes.count > 1 {
                AttributedString(
                    localized: "\(attributes) modifier (your choice)",
                    bundle: .module,
                    locale: style.locale,
                )
            } else {
                AttributedString(localized: "\(attributes) modifier", bundle: .module, locale: style.locale)
            }

            var proficiency = switch style.case {
            case .capitalized:
                AttributedString(localized: "Proficiency Bonus", bundle: .module, locale: style.locale)
            case .lowercased:
                AttributedString(localized: "proficiency bonus", bundle: .module, locale: style.locale)
            }

            if style.possessive == .shown {
                ability = AttributedString(localized: "your \(ability)", bundle: .module, locale: style.locale)
                proficiency = AttributedString(localized: "your \(proficiency)", bundle: .module, locale: style.locale)
            }

            let (first, second) = switch style.order {
            case .abilityFirst: (ability, proficiency)
            case .proficiencyFirst: (proficiency, ability)
            }

            var attributed = switch style.kind {
            case .attackModifier:
                AttributedString(
                    localized: "\(heading) = \(first) + \(second)",
                    bundle: .module,
                    locale: style.locale,
                )
            case .difficultyClass:
                AttributedString(
                    localized: "\(heading) = 8 + \(first) + \(second)",
                    bundle: .module,
                    locale: style.locale,
                )
            }
            attributed.abilityFormula = value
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
    func format(_ value: Entry.AbilityFormula) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Entry.AbilityFormula.FormatStyle {
    /// Returns a format style to format the formula for an attack modifier.
    ///
    /// - Parameters:
    ///   - case: How to capitalize Proficiency Bonus.
    ///   - order: Order of the modifier and Proficiency Bonus.
    ///   - possessive: Whether the formula is addressed to the reader.
    ///   - attributeStyle: Format style to use for each attribute.
    /// - Returns: Format style.
    static func abilityAttackMod(
        case: Self.Case = .capitalized,
        order: Self.Order = .abilityFirst,
        possessive: Self.Possessive = .hidden,
        attributeStyle: Entry.AbilityFormula.Attribute.FormatStyle = .formulaAttribute(),
    ) -> Self {
        Self(kind: .attackModifier, case: `case`, order: order, possessive: possessive, attributeStyle: attributeStyle)
    }

    /// Returns a format style to format the formula for the Difficulty Class of a saving throw.
    ///
    /// - Parameters:
    ///   - case: How to capitalize Proficiency Bonus.
    ///   - order: Order of the modifier and Proficiency Bonus.
    ///   - possessive: Whether the formula is addressed to the reader.
    ///   - attributeStyle: Format style to use for each attribute.
    /// - Returns: Format style.
    static func abilityDc(
        case: Self.Case = .capitalized,
        order: Self.Order = .abilityFirst,
        possessive: Self.Possessive = .hidden,
        attributeStyle: Entry.AbilityFormula.Attribute.FormatStyle = .formulaAttribute(),
    ) -> Self {
        Self(kind: .difficultyClass, case: `case`, order: order, possessive: possessive, attributeStyle: attributeStyle)
    }
}
