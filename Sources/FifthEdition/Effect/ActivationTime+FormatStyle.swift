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
        /// always in lowercase, and units from homebrew are as written.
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

        /// How to write a single action, bonus action or reaction.
        ///
        /// For example:
        /// ```swift
        /// ActivationTime(.action, number: 1)
        ///     .formatted(.activationTime(singular: .named))
        /// // "Action"
        ///
        /// ActivationTime(.action, number: 1)
        ///     .formatted(.activationTime(singular: .counted))
        /// // "1 Action"
        /// ```
        public enum Singular: String, CaseIterable, Codable, Sendable {
            /// Name a single action without its number, as in 2024 stat blocks.
            case named

            /// Give the number of a single action, as in 2014 stat blocks.
            case counted
        }

        /// How to capitalize the formatted value.
        public var `case`: Case

        /// How to write a single action, bonus action or reaction.
        public var singular: Singular

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the formatted value.
        ///   - singular: How to write a single action, bonus action or reaction.
        ///   - locale: The locale of the format style.
        public init(case: Case = .capitalized,
                    singular: Singular = .named,
                    locale: Locale = .autoupdatingCurrent)
        {
            self.case = `case`
            self.singular = singular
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
            // A single action is named without its number in 2024 stat blocks.
            let number: Int? = switch (value.unit, value.number) {
            case (.action, 1), (.bonusAction, 1), (.reaction, 1): style.singular == .counted ? 1 : nil
            default: value.number
            }

            var attributed = switch (value.unit, number, style.case) {
            case (.free, _, .capitalized):
                AttributedString(localized: "Free", bundle: .module, locale: style.locale)
            case (.free, _, .lowercased):
                AttributedString(localized: "free", bundle: .module, locale: style.locale)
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
            case (.varies, _, .capitalized):
                AttributedString(localized: "Varies", bundle: .module, locale: style.locale)
            case (.varies, _, .lowercased):
                AttributedString(localized: "varies", bundle: .module, locale: style.locale)
            case (.special, _, .capitalized):
                AttributedString(localized: "Special", bundle: .module, locale: style.locale)
            case (.special, _, .lowercased):
                AttributedString(localized: "special", bundle: .module, locale: style.locale)
            case let (unit, number?, _) where number > 1:
                AttributedString(
                    localized: "^[\(number) \(unit.rawValue)](inflect: true)",
                    bundle: .module,
                    locale: style.locale,
                )
            case let (unit, number?, _):
                AttributedString(
                    localized: "\(number.formatted(.number.locale(style.locale))) \(unit.rawValue)",
                    bundle: .module,
                    locale: style.locale,
                )
            case let (unit, nil, _):
                AttributedString(unit.rawValue)
            }

            if let condition = value.condition {
                let attributedCondition = condition.formatted(.markup.attributed.locale(style.locale))
                attributed = AttributedString(
                    localized: "\(attributed), \(attributedCondition)",
                    bundle: .module,
                    locale: style.locale,
                )
            }

            if let note = value.note {
                let attributedNote = note.formatted(.markup.attributed.locale(style.locale))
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
    ///   - singular: How to write a single action, bonus action or reaction.
    /// - Returns: Format style.
    static func activationTime(case: Self.Case = .capitalized, singular: Self.Singular = .named) -> Self {
        Self(case: `case`, singular: singular)
    }
}

public extension ActivationTime {
    /// Converts between collections of ``ActivationTime`` values and their textual representations.
    ///
    /// The activation times are listed in order as alternatives.
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle, Sendable
        where Base.Element == ActivationTime
    {
        /// Format style to use for values.
        public private(set) var memberStyle: ActivationTime.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: ActivationTime.FormatStyle, locale: Locale = .autoupdatingCurrent) {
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

public extension ActivationTime.ListFormatStyle {
    /// Converts between collections of ``ActivationTime`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: ActivationTime.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            value
                .sorted()
                .map { time in
                    time.formatted(style.memberStyle.locale(style.locale).attributed)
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
    func format(_ value: Base) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle {
    /// Returns a format style to format collections of activation times.
    ///
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func activationTimes<Base>(memberStyle: ActivationTime.FormatStyle) -> Self
        where Self == ActivationTime.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format collections of activation times.
    ///
    /// - Returns: Format style.
    static func activationTimes<Base>() -> Self where Self == ActivationTime.ListFormatStyle<Base> {
        Self(memberStyle: ActivationTime.FormatStyle())
    }
}
