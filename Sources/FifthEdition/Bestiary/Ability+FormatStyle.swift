//
//  Ability+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/7/26.
//

import Foundation

public extension Ability {
    /// Converts between ``Ability`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// Ability.strength
        ///     .formatted(.ability(case: .capitalized))
        /// // "Strength"
        ///
        /// Ability.strength
        ///     .formatted(.ability(case: .lowercased))
        /// // "strength"
        ///
        /// Ability.strength
        ///     .formatted(.ability(case: .uppercased))
        /// // "STRENGTH"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word, as in 2024 stat blocks.
            case capitalized

            /// Use lowercase, as in 2014 stat blocks.
            case lowercased

            /// Use uppercase throughout, as in headers.
            case uppercased
        }

        /// Width of the formatted value.
        ///
        /// For example:
        /// ```swift
        /// Ability.strength
        ///     .formatted(.ability(width: .standard))
        /// // "Strength"
        ///
        /// Ability.strength
        ///     .formatted(.ability(width: .short))
        /// // "Str"
        /// ```
        public enum Width: String, CaseIterable, Codable, Sendable {
            /// Full name of the ability.
            case standard

            /// Three-letter abbreviation of the ability, as in ability scores.
            case short
        }

        /// How to capitalize the formatted value.
        public var `case`: Case

        /// Width of the formatted value.
        public var width: Width

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the formatted value.
        ///   - width: Width of the formatted value.
        ///   - locale: The locale of the format style.
        public init(case: Case = .capitalized, width: Width = .standard, locale: Locale = .autoupdatingCurrent) {
            self.case = `case`
            self.width = width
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

public extension Ability.FormatStyle {
    /// Converts between ``Ability`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Ability.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Ability) -> AttributedString {
            let rawValue = switch style.width {
            case .standard: value.rawValue
            case .short: value.abbreviation
            }

            // Capitalization of English game term not localized.
            var attributed = switch style.case {
            case .capitalized: AttributedString(rawValue.capitalized)
            case .lowercased: AttributedString(rawValue.lowercased())
            case .uppercased: AttributedString(rawValue.uppercased())
            }

            attributed.ability = value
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
    func format(_ value: Ability) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Ability.FormatStyle {
    /// Returns a format style to format an ability.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    ///   - width: Width of the formatted value.
    /// - Returns: Formatted value.
    static func ability(case: Self.Case = .capitalized, width: Self.Width = .standard) -> Self {
        Self(case: `case`, width: width)
    }
}

public extension Ability {
    /// Converts between collections of ``Ability`` values and their textual representations.
    ///
    /// The abilities are listed in the order that stat blocks print them.
    ///
    /// For example:
    /// ```swift
    /// let savingThrows: Set<Ability> = [.wisdom, .intelligence]
    ///
    /// savingThrows
    ///     .formatted(.abilities(width: .standard))
    /// // "Intelligence and Wisdom"
    ///
    /// savingThrows
    ///     .formatted(.abilities(width: .narrow))
    /// // "Intelligence, Wisdom"
    /// ```
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle, Sendable where Base.Element == Ability {
        /// The type of the list.
        public typealias ListType = AttributedListFormatStyle<Ability.FormatStyle.Attributed, [Ability]>.ListType

        /// The size of the list.
        public typealias Width = AttributedListFormatStyle<Ability.FormatStyle.Attributed, [Ability]>.Width

        /// Format style to use for values.
        public private(set) var memberStyle: Ability.FormatStyle

        /// The type of the list.
        public var listType: ListType

        /// The size of the list.
        public var width: Width

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - type: The type of the list.
        ///   - width: The size of the list.
        ///   - locale: The locale of the format style.
        public init(
            memberStyle: Ability.FormatStyle = Ability.FormatStyle(),
            type: ListType = .and,
            width: Width = .standard,
            locale: Locale = .autoupdatingCurrent,
        ) {
            self.memberStyle = memberStyle
            listType = type
            self.width = width
            self.locale = locale
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var new = self
            new.locale = locale
            return new
        }
    }
}

public extension Ability.ListFormatStyle {
    /// Converts between collections of ``Ability`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Ability.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            value
                .sorted()
                .formatted(
                    .list(memberStyle: style.memberStyle.attributed, type: style.listType, width: style.width)
                        .locale(style.locale),
                )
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
    func format(_ value: Base) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle {
    /// Returns a format style to format collections of abilities.
    ///
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    ///   - type: The type of the list.
    ///   - width: The size of the list.
    /// - Returns: Format style.
    static func abilities<Base>(
        memberStyle: Ability.FormatStyle = Ability.FormatStyle(),
        type: Self.ListType = .and,
        width: Self.Width = .standard,
    ) -> Self where Self == Ability.ListFormatStyle<Base> {
        Self(memberStyle: memberStyle, type: type, width: width)
    }
}

public extension AbilityModifier {
    /// Converts between ``AbilityModifier`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// The locale of the format style.
        public var locale: Locale

        /// Roll made with the modifier, set as the `roll` attribute of the attributed text of a modifier that is a
        /// number.
        public var roll: MarkupRoll?

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - roll: Roll made with the modifier, set as the `roll` attribute of the attributed text.
        ///   - locale: The locale of the format style.
        public init(roll: MarkupRoll? = nil, locale: Locale = .autoupdatingCurrent) {
            self.roll = roll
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

public extension AbilityModifier.FormatStyle {
    /// Converts between ``AbilityModifier`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: AbilityModifier.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: AbilityModifier) -> AttributedString {
            var attributed = switch value {
            case let .modifier(modifier):
                modifier.formatted(.number.sign(strategy: .always()).locale(style.locale).attributed)
            case let .special(special):
                AttributedString(special)
            }

            attributed.abilityModifier = value

            // Special rules are not rolled.
            if let roll = style.roll, case .modifier = value {
                attributed.roll = roll
            }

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
    func format(_ value: AbilityModifier) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == AbilityModifier.FormatStyle {
    /// Returns a format style to format an ability modifier.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    ///   - width: Width of the formatted value.
    /// - Returns: Formatted value.
    static var abilityModifier: Self {
        Self()
    }

    /// Returns a format style to format an ability modifier that a roll is made with.
    ///
    /// - Parameter roll: Roll made with the modifier, set as the `roll` attribute of the attributed text.
    /// - Returns: Format style.
    static func abilityModifier(roll: MarkupRoll?) -> Self {
        Self(roll: roll)
    }
}

public extension AbilityScore {
    /// Converts between ``AbilityScore`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameter locale: The locale of the format style.
        public init(locale: Locale = .autoupdatingCurrent) {
            self.locale = locale
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var copy = self
            copy.locale = locale
            return copy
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

public extension AbilityScore.FormatStyle {
    /// Converts between ``AbilityScore`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        public private(set) var style: AbilityScore.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: AbilityScore) -> AttributedString {
            var attributed = switch value {
            case let .score(score):
                score.formatted(.number.locale(style.locale).attributed)
            case let .special(special):
                special.formatted(.markup.attributed.locale(style.locale))
            }

            attributed.abilityScore = value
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
    func format(_ value: AbilityScore) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == AbilityScore.FormatStyle {
    /// Returns a format style to format an ability score.
    static var abilityScore: Self {
        Self()
    }
}

public extension Passive {
    /// Converts between ``Passive`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameter locale: The locale of the format style.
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

public extension Passive.FormatStyle {
    /// Converts between ``Passive`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Passive.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Passive) -> AttributedString {
            var attributed = switch value {
            case let .passive(passive):
                passive.formatted(.number.locale(style.locale).attributed)
            case let .special(special):
                AttributedString(special)
            }

            attributed.passive = value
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
    func format(_ value: Passive) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Passive.FormatStyle {
    /// Returns a format style to format a passive score.
    static var passive: Self {
        Self()
    }
}

public extension Skill {
    /// Converts between ``Skill`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// Skill.sleightOfHand
        ///     .formatted(.skill(case: .titleCased))
        /// // "Sleight of Hand"
        ///
        /// Skill.sleightOfHand
        ///     .formatted(.skill(case: .lowercased))
        /// // "sleight of hand"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word but the short ones such as "of", as in 2024 stat blocks.
            case titleCased

            /// Use lowercase, as in 2014 stat blocks.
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
        public init(case: Case = .titleCased, locale: Locale = .autoupdatingCurrent) {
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

public extension Skill.FormatStyle {
    /// Converts between ``Skill`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Skill.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Skill) -> AttributedString {
            // Capitalization of English game term not localized.
            var attributed = switch style.case {
            case .titleCased: AttributedString(value.rawValue).titleCased
            case .lowercased: AttributedString(value.rawValue.lowercased())
            }

            attributed.skill = value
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
    func format(_ value: Skill) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Skill.FormatStyle {
    /// Returns a format style to format a skill.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    /// - Returns: Formatted value.
    static func skill(case: Self.Case = .titleCased) -> Self {
        Self(case: `case`)
    }
}
