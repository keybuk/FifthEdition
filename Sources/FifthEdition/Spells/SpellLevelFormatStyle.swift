//
//  SpellLevelFormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/19/26.
//

import Foundation

/// Converts between spell levels and their textual representations.
///
/// A spell level of `0` is a cantrip.
public struct SpellLevelFormatStyle: FormatStyle, Sendable {
    /// How to capitalize the formatted value.
    ///
    /// For example:
    /// ```swift
    /// 3.formatted(.spellLevel(case: .capitalized))
    /// // "Level 3"
    ///
    /// 3.formatted(.spellLevel(case: .lowercased))
    /// // "level 3"
    /// ```
    public enum Case: String, CaseIterable, Codable, Sendable {
        /// Capitalize each word, as in 2024 stat blocks.
        case capitalized

        /// Use lowercase, as in 2014 stat blocks.
        case lowercased
    }

    /// How to write the number of the level.
    ///
    /// For example:
    /// ```swift
    /// 3.formatted(.spellLevel(number: .cardinal))
    /// // "Level 3"
    ///
    /// 3.formatted(.spellLevel(number: .ordinal))
    /// // "3rd-Level"
    /// ```
    public enum Number: String, CaseIterable, Codable, Sendable {
        /// Use a cardinal number after the word, as in 2024 stat blocks.
        case cardinal

        /// Use an ordinal number before the word, as in 2014 stat blocks.
        case ordinal
    }

    /// How to capitalize the formatted value.
    public var `case`: Case

    /// How to write the number of the level.
    public var number: Number

    /// The locale of the format style.
    public var locale: Locale

    /// Creates a format style.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    ///   - number: How to write the number of the level.
    ///   - locale: The locale of the format style.
    public init(case: Case = .capitalized, number: Number = .cardinal, locale: Locale = .autoupdatingCurrent) {
        self.case = `case`
        self.number = number
        self.locale = locale
    }

    /// Modifies the format style to use the specified locale.
    public func locale(_ locale: Locale) -> Self {
        var new = self
        new.locale = locale
        return new
    }
}

public extension SpellLevelFormatStyle {
    /// Converts between spell levels and their attributed textual representations.
    struct Attributed: FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: SpellLevelFormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Int) -> AttributedString {
            let formatter = NumberFormatter()
            formatter.numberStyle = .ordinal
            formatter.locale = style.locale

            let ordinal = formatter.string(from: value as NSNumber) ?? value.formatted(.number.locale(style.locale))
            var attributed = switch (value, style.number, style.case) {
            case (0, _, .capitalized):
                AttributedString(localized: "Cantrip", bundle: .module, locale: style.locale)
            case (0, _, .lowercased):
                AttributedString(localized: "cantrip", bundle: .module, locale: style.locale)
            case (_, .cardinal, .capitalized):
                AttributedString(
                    localized: "Level \(value.formatted(.number.locale(style.locale)))",
                    bundle: .module,
                    locale: style.locale,
                )
            case (_, .cardinal, .lowercased):
                AttributedString(
                    localized: "level \(value.formatted(.number.locale(style.locale)))",
                    bundle: .module,
                    locale: style.locale,
                )
            case (_, .ordinal, .capitalized):
                AttributedString(localized: "\(ordinal)-Level", bundle: .module, locale: style.locale)
            case (_, .ordinal, .lowercased):
                AttributedString(localized: "\(ordinal)-level", bundle: .module, locale: style.locale)
            }

            attributed.spellLevel = value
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
    func format(_ value: Int) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == SpellLevelFormatStyle {
    /// Returns a format style to format the level of a spell.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    ///   - number: How to write the number of the level.
    /// - Returns: Format style.
    static func spellLevel(case: Self.Case = .capitalized, number: Self.Number = .cardinal) -> Self {
        Self(case: `case`, number: number)
    }
}
