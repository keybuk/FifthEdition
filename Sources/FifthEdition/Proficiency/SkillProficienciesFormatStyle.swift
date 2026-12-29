//
//  SkillProficienciesFormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

/// Converts between proficiencies in skills and their textual representations.
///
/// Where the value holds more than one set of proficiencies, they are alternatives that the player chooses between.
public struct SkillProficienciesFormatStyle: FormatStyle, Sendable {
    /// How to write the skills that the player chooses from.
    ///
    /// For example:
    /// ```swift
    /// let proficiencies = [
    ///     Proficiencies<Skill>(choices: [
    ///         .init(from: [.value(.history), .value(.insight), .value(.religion)], count: 2),
    ///     ]),
    /// ]
    ///
    /// proficiencies
    ///     .formatted(.skillProficiencies(choice: .listed))
    /// // "Choose 2: History, Insight, or Religion"
    ///
    /// proficiencies
    ///     .formatted(.skillProficiencies(choice: .sentence))
    /// // "Choose two from History, Insight, and Religion"
    /// ```
    public enum Choice: String, CaseIterable, Codable, Sendable {
        /// List the skills after the number to choose, as for classes in 2024 books.
        case listed

        /// Write the choice as a sentence, as for classes in 2014 books.
        case sentence
    }

    /// How to write the skills that the player chooses from.
    public var choice: Choice

    /// Format style to use for each skill.
    public var skillStyle: Skill.FormatStyle

    /// The locale of the format style.
    public var locale: Locale

    /// Creates a format style.
    ///
    /// - Parameters:
    ///   - choice: How to write the skills that the player chooses from.
    ///   - skillStyle: Format style to use for each skill.
    ///   - locale: The locale of the format style.
    public init(
        choice: Choice = .listed,
        skillStyle: Skill.FormatStyle = Skill.FormatStyle(),
        locale: Locale = .autoupdatingCurrent,
    ) {
        self.choice = choice
        self.skillStyle = skillStyle
        self.locale = locale
    }

    /// Modifies the format style to use the specified locale.
    public func locale(_ locale: Locale) -> Self {
        var new = self
        new.locale = locale
        return new
    }
}

public extension SkillProficienciesFormatStyle {
    /// Converts between proficiencies in skills and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: SkillProficienciesFormatStyle

        /// Formats a value, using this style.
        public func format(_ value: [Proficiencies<Skill>]) -> AttributedString {
            value
                .map(style.format(proficiencies:))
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
    func format(_ value: [Proficiencies<Skill>]) -> String {
        String(attributed.format(value).characters)
    }
}

private extension SkillProficienciesFormatStyle {
    /// Formats one set of proficiencies.
    /// - Parameter proficiencies: Proficiencies to format.
    /// - Returns: Skills that are given, and then those that the player chooses.
    func format(proficiencies: Proficiencies<Skill>) -> AttributedString {
        let given = proficiencies.values
            .sorted { $0.rawValue < $1.rawValue }
            .formatted(.list(memberStyle: skillStyle.attributed, type: .and).locale(locale))
        let choices = proficiencies.choices
            .map(format(choice:))
            .sorted { String($0.characters) < String($1.characters) }

        let separator = AttributedString(localized: "; ", bundle: .module, locale: locale)
        let parts = proficiencies.values.isEmpty ? choices : [given] + choices
        return parts.dropFirst().reduce(parts.first ?? AttributedString()) { $0 + separator + $1 }
    }

    /// Formats a choice of proficiencies.
    /// - Parameter choice: Choice to format.
    /// - Returns: Number of skills to choose, and the skills to choose from unless they are all of them.
    func format(choice: Proficiencies<Skill>.Choice) -> AttributedString {
        let skills = choice.from.compactMap { option in
            if case let .value(skill) = option { skill } else { nil }
        }
        let count = choice.count.formatted(.number.locale(locale))

        let formatter = NumberFormatter()
        formatter.numberStyle = .spellOut
        formatter.locale = locale
        let spelledOut = formatter.string(from: choice.count as NSNumber) ?? count

        // Some classes list every skill rather than say that any will do.
        if choice.from.contains(.group(.any)) || skills.count == Skill.allCases.count {
            return switch self.choice {
            case .listed:
                AttributedString(
                    localized: "*Choose any ^[\(choice.count) skill](inflect: true)*",
                    bundle: .module,
                    locale: locale,
                )
            case .sentence: AttributedString(localized: "Choose any \(spelledOut)", bundle: .module, locale: locale)
            }
        }

        let type: AttributedListFormatStyle<Skill.FormatStyle.Attributed, [Skill]>.ListType = switch self.choice {
        case .listed: .or
        case .sentence: .and
        }
        let list = skills
            .sorted { $0.rawValue < $1.rawValue }
            .formatted(.list(memberStyle: skillStyle.attributed, type: type).locale(locale))
        return switch self.choice {
        case .listed: AttributedString(localized: "*Choose \(count):* \(list)", bundle: .module, locale: locale)
        case .sentence:
            AttributedString(localized: "Choose \(spelledOut) from \(list)", bundle: .module, locale: locale)
        }
    }
}

public extension FormatStyle where Self == SkillProficienciesFormatStyle {
    /// Returns a format style to format proficiencies in skills.
    ///
    /// - Parameters:
    ///   - choice: How to write the skills that the player chooses from.
    ///   - skillStyle: Format style to use for each skill.
    /// - Returns: Format style.
    static func skillProficiencies(
        choice: Self.Choice = .listed,
        skillStyle: Skill.FormatStyle = Skill.FormatStyle(),
    ) -> Self {
        Self(choice: choice, skillStyle: skillStyle)
    }
}
