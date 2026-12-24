//
//  AbilityScoreIncrease+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension AbilityScoreIncrease {
    /// Converts between ``AbilityScoreIncrease`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How much to write.
        ///
        /// For example:
        /// ```swift
        /// AbilityScoreIncrease([.dexterity: 2, .wisdom: 1])
        ///     .formatted(.abilityScoreIncrease(width: .narrow))
        /// // "Dex +2, Wis +1"
        ///
        /// AbilityScoreIncrease(choice: .init(from: [.strength, .dexterity]))
        ///     .formatted(.abilityScoreIncrease(width: .wide))
        /// // "Increase your Strength or Dexterity score by 1, to a maximum of 20."
        /// ```
        public enum Width: String, CaseIterable, Codable, Sendable {
            /// Abbreviate the abilities and amounts, as in the stats of a species.
            case narrow

            /// Write sentences, as in the text of a feat.
            case wide
        }

        /// How much to write.
        public var width: Width

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - width: How much to write.
        ///   - locale: The locale of the format style.
        public init(width: Width = .wide, locale: Locale = .autoupdatingCurrent) {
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

public extension AbilityScoreIncrease.FormatStyle {
    /// Converts between ``AbilityScoreIncrease`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: AbilityScoreIncrease.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: AbilityScoreIncrease) -> AttributedString {
            // The text of a choice takes the place of the usual wording, which only has room in a sentence.
            var attributed = switch (style.width, value.choice?.text) {
            case (.narrow, _): style.narrow(value)
            case (.wide, nil): style.wide(value)
            case let (.wide, text?): MarkupFormatStyle(locale: style.locale).attributed.format(text)
            }

            attributed.abilityScoreIncrease = value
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
    func format(_ value: AbilityScoreIncrease) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == AbilityScoreIncrease.FormatStyle {
    /// Returns a format style to format an ability score increase.
    ///
    /// - Parameters:
    ///   - width: How much to write.
    /// - Returns: Format style.
    static func abilityScoreIncrease(width: Self.Width = .wide) -> Self {
        Self(width: width)
    }
}

private extension AbilityScoreIncrease.FormatStyle {
    /// Formats an increase as abbreviated abilities and amounts.
    /// - Parameter value: Increase to format.
    /// - Returns: Largest increase first, and then any choice.
    func narrow(_ value: AbilityScoreIncrease) -> AttributedString {
        let signed: IntegerFormatStyle<Int> = .number.sign(strategy: .always()).locale(locale)
        var parts = value.abilities
            .sorted { if $0.value != $1.value { $0.value > $1.value } else { $0.key < $1.key } }
            .map { ability, amount in
                AttributedString(
                    localized: "\(names([ability])) \(amount.formatted(signed))",
                    bundle: .module,
                    locale: locale,
                )
            }

        if let choice = value.choice {
            let amounts = choice.amounts.map { $0.formatted(signed) }.joined(separator: "/")
            let part = if choice.from.count == Ability.allCases.count {
                AttributedString(localized: "Any \(amounts)", bundle: .module, locale: locale)
            } else if choice.from.isDisjoint(with: value.abilities.keys),
                      choice.from.count + value.abilities.count == Ability.allCases.count
            {
                AttributedString(localized: "Any Other \(amounts)", bundle: .module, locale: locale)
            } else {
                AttributedString(localized: "\(names(choice.from)) \(amounts)", bundle: .module, locale: locale)
            }
            parts.append(part)
        }

        let separator = AttributedString(localized: ", ", bundle: .module, locale: locale)
        return parts.dropFirst().reduce(parts.first ?? AttributedString()) { $0 + separator + $1 }
    }

    /// Formats the names of abilities for a choice of one of them, or for only one.
    /// - Parameter abilities: Abilities to format.
    /// - Returns: Abbreviated names separated by slashes, or full names in a list.
    func names(_ abilities: Set<Ability>) -> AttributedString {
        switch width {
        case .narrow:
            abilities.sorted().enumerated().reduce(into: AttributedString()) { names, ability in
                if ability.offset > 0 { names.append(AttributedString("/")) }
                names.append(ability.element.formatted(.ability(width: .short).attributed.locale(locale)))
            }
        case .wide:
            abilities
                .sorted()
                .formatted(.list(memberStyle: .ability().attributed, type: .or).locale(locale))
        }
    }

    /// Formats an increase as sentences.
    /// - Parameter value: Increase to format.
    /// - Returns: Sentence for each ability, and for any choice.
    func wide(_ value: AbilityScoreIncrease) -> AttributedString {
        let number: IntegerFormatStyle<Int> = .number.locale(locale)
        let maximum = (value.maximum ?? 20).formatted(number)
        var sentences = value.abilities.sorted { $0.key < $1.key }.map { ability, amount in
            AttributedString(
                localized: """
                Increase your \(names([ability])) score by \(amount.formatted(number)), to a maximum of \(maximum).
                """,
                bundle: .module,
                locale: locale,
            )
        }

        if let choice = value.choice {
            let isAny = choice.from.count == Ability.allCases.count
            let amounts = choice.amounts.enumerated().map { index, amount in
                if index == 0 {
                    String(
                        localized: "an ability score to increase by \(amount.formatted(number))",
                        bundle: .module,
                        locale: locale,
                    )
                } else {
                    String(
                        localized: "another to increase by \(amount.formatted(number))",
                        bundle: .module,
                        locale: locale,
                    )
                }
            }

            let sentence = switch (choice.amounts.count, isAny) {
            case (1, true):
                AttributedString(
                    localized: """
                    Increase one ability score of your choice by \(choice.amounts[0].formatted(number)), to a \
                    maximum of \(maximum).
                    """,
                    bundle: .module,
                    locale: locale,
                )
            case (1, false):
                AttributedString(
                    localized: """
                    Increase your \(names(choice.from)) score by \(choice.amounts[0].formatted(number)), to a \
                    maximum of \(maximum).
                    """,
                    bundle: .module,
                    locale: locale,
                )
            case (_, true):
                AttributedString(
                    localized: """
                    Choose \(amounts.formatted(.list(type: .and).locale(locale))), to a maximum of \(maximum).
                    """,
                    bundle: .module,
                    locale: locale,
                )
            case (_, false):
                AttributedString(
                    localized: """
                    From \(names(choice.from)), choose \(amounts.formatted(.list(type: .and).locale(locale))), to a \
                    maximum of \(maximum).
                    """,
                    bundle: .module,
                    locale: locale,
                )
            }
            sentences.append(sentence)
        }

        return sentences.enumerated().reduce(into: AttributedString()) { paragraph, sentence in
            if sentence.offset > 0 { paragraph.append(AttributedString(" ")) }
            paragraph.append(sentence.element)
        }
    }
}

public extension AbilityScoreIncrease {
    /// Converts between collections of ``AbilityScoreIncrease`` values and their textual representations.
    ///
    /// The player chooses one of the increases, so they are a list of alternatives in the order that the book gives
    /// them.
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle,
        Sendable where Base.Element == AbilityScoreIncrease
    {
        /// Format style to use for values.
        public private(set) var memberStyle: AbilityScoreIncrease.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: AbilityScoreIncrease.FormatStyle, locale: Locale = .autoupdatingCurrent) {
            self.memberStyle = memberStyle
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

public extension AbilityScoreIncrease.ListFormatStyle {
    /// Converts between collections of ``AbilityScoreIncrease`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: AbilityScoreIncrease.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            value.formatted(
                .list(memberStyle: style.memberStyle.locale(style.locale).attributed, type: .or).locale(style.locale),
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
    /// Returns a format style to format collections of ability score increases.
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func abilityScoreIncreases<Base>(memberStyle: AbilityScoreIncrease.FormatStyle) -> Self
        where Self == AbilityScoreIncrease.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format collections of ability score increases.
    /// - Returns: Format style.
    static func abilityScoreIncreases<Base>() -> Self where Self == AbilityScoreIncrease.ListFormatStyle<Base> {
        Self(memberStyle: AbilityScoreIncrease.FormatStyle())
    }
}
