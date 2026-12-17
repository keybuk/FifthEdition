//
//  ActivationTime+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation

public extension ActivationTime {
    /// Converts between ``ActivationTime`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// Only actions, bonus actions, reactions and special times are capitalized; rounds, minutes and hours are
        /// always in lowercase.
        ///
        /// For example:
        /// ```swift
        /// ActivationTime(.bonusAction, number: 1)
        ///     .formatted(.activationTime(case: .capitalized))
        /// // "Bonus Action"
        ///
        /// ActivationTime(.bonusAction, number: 1)
        ///     .formatted(.activationTime(case: .lowercased))
        /// // "bonus action"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word, as in 2024 stat blocks.
            case capitalized

            /// Use lowercase, as in 2014 stat blocks.
            case lowercased
        }

        /// Whether the number is shown for a single action, bonus action or reaction.
        ///
        /// For example:
        /// ```swift
        /// ActivationTime(.action, number: 1)
        ///     .formatted(.activationTime(singleNumber: .hidden))
        /// // "Action"
        ///
        /// ActivationTime(.action, number: 1)
        ///     .formatted(.activationTime(singleNumber: .shown))
        /// // "1 Action"
        /// ```
        public enum SingleNumber: String, CaseIterable, Codable, Sendable {
            /// Name a single action without its number, as in 2024 stat blocks.
            case hidden

            /// Give the number of a single action, as in 2014 stat blocks.
            case shown
        }

        /// How to capitalize the formatted value.
        public var `case`: Case

        /// Whether the number is shown for a single action, bonus action or reaction.
        public var singleNumber: SingleNumber

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the formatted value.
        ///   - singleNumber: Whether the number is shown for a single action, bonus action or reaction.
        ///   - locale: The locale of the format style.
        public init(case: Case = .capitalized,
                    singleNumber: SingleNumber = .hidden,
                    locale: Locale = .autoupdatingCurrent)
        {
            self.case = `case`
            self.singleNumber = singleNumber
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

public extension ActivationTime.FormatStyle {
    /// Converts between ``ActivationTime`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: ActivationTime.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: ActivationTime) -> AttributedString {
            // A single action is named without its number in 2024 stat blocks
            let number: Int? = switch (value.unit, value.number) {
            case (.action, 1), (.bonusAction, 1), (.reaction, 1): style.singleNumber == .shown ? 1 : nil
            default: value.number
            }

            var attributed = switch (value.unit, number, style.case) {
            case (.action, nil, .capitalized):
                AttributedString(localized: "Action", bundle: .module, locale: style.locale)
            case (.action, nil, .lowercased):
                AttributedString(localized: "action", bundle: .module, locale: style.locale)
            case let (.action, number?, .capitalized):
                AttributedString(localized: "^[\(number) Action](inflect: true)", bundle: .module, locale: style.locale)
            case let (.action, number?, .lowercased):
                AttributedString(localized: "^[\(number) action](inflect: true)", bundle: .module, locale: style.locale)
            case (.bonusAction, nil, .capitalized):
                AttributedString(localized: "Bonus Action", bundle: .module, locale: style.locale)
            case (.bonusAction, nil, .lowercased):
                AttributedString(localized: "bonus action", bundle: .module, locale: style.locale)
            case let (.bonusAction, number?, .capitalized):
                AttributedString(
                    localized: "^[\(number) Bonus Action](inflect: true)",
                    bundle: .module,
                    locale: style.locale,
                )
            case let (.bonusAction, number?, .lowercased):
                AttributedString(
                    localized: "^[\(number) bonus action](inflect: true)",
                    bundle: .module,
                    locale: style.locale,
                )
            case (.reaction, nil, .capitalized):
                AttributedString(localized: "Reaction", bundle: .module, locale: style.locale)
            case (.reaction, nil, .lowercased):
                AttributedString(localized: "reaction", bundle: .module, locale: style.locale)
            case let (.reaction, number?, .capitalized):
                AttributedString(
                    localized: "^[\(number) Reaction](inflect: true)",
                    bundle: .module,
                    locale: style.locale,
                )
            case let (.reaction, number?, .lowercased):
                AttributedString(
                    localized: "^[\(number) reaction](inflect: true)",
                    bundle: .module,
                    locale: style.locale,
                )
            case (.round, nil, _):
                AttributedString(localized: "round", bundle: .module, locale: style.locale)
            case let (.round, number?, _):
                AttributedString(localized: "^[\(number) round](inflect: true)", bundle: .module, locale: style.locale)
            case (.minute, nil, _):
                AttributedString(localized: "minute", bundle: .module, locale: style.locale)
            case let (.minute, number?, _):
                AttributedString(
                    Duration.seconds(number * 60)
                        .formatted(.units(allowed: [.minutes], width: .wide).locale(style.locale)),
                )
            case (.hour, nil, _):
                AttributedString(localized: "hour", bundle: .module, locale: style.locale)
            case let (.hour, number?, _):
                AttributedString(
                    Duration.seconds(number * 3600)
                        .formatted(.units(allowed: [.hours], width: .wide).locale(style.locale)),
                )
            case (.special, _, .capitalized):
                AttributedString(localized: "Special", bundle: .module, locale: style.locale)
            case (.special, _, .lowercased):
                AttributedString(localized: "special", bundle: .module, locale: style.locale)
            }

            if let condition = value.condition {
                let attributedCondition = MarkupFormatStyle(locale: style.locale).attributed.format(condition)
                attributed = AttributedString(
                    localized: "\(attributed), \(attributedCondition)",
                    bundle: .module,
                    locale: style.locale,
                )
            }

            if let note = value.note {
                let attributedNote = MarkupFormatStyle(locale: style.locale).attributed.format(note)
                attributed = AttributedString(
                    localized: "\(attributed) (\(attributedNote))",
                    bundle: .module,
                    locale: style.locale,
                )
            }

            attributed.activationTime = value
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
    func format(_ value: ActivationTime) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == ActivationTime.FormatStyle {
    /// Returns a format style to format an activation time.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    ///   - singleNumber: Whether the number is shown for a single action, bonus action or reaction.
    /// - Returns: Format style.
    static func activationTime(case: Self.Case = .capitalized, singleNumber: Self.SingleNumber = .hidden) -> Self {
        Self(case: `case`, singleNumber: singleNumber)
    }
}
