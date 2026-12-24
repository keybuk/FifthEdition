//
//  Susceptible+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/7/26.
//

import Algorithms
import Foundation

public extension Susceptible {
    /// Converts between ``Susceptible`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// Susceptible.condition(.blinded)
        ///     .formatted(.susceptible(case: .capitalized))
        /// // "BLINDED"
        ///
        /// Susceptible.condition(.blinded)
        ///     .formatted(.susceptible(case: .lowercased))
        /// // "blinded"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word, as in 2024 stat blocks.
            case capitalized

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
        public init(case: Case = .capitalized, locale: Locale = .autoupdatingCurrent) {
            self.case = `case`
            self.locale = locale
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var new = self
            new.locale = locale
            return new
        }

        /// Returns the matching style for formatting ``Condition``.
        fileprivate var condition: Condition.FormatStyle {
            switch `case` {
            case .capitalized: .condition(case: .capitalized)
            case .lowercased: .condition(case: .lowercased)
            }
        }

        /// Returns the matching style for formatting ``Damage``.
        fileprivate var damage: Damage.FormatStyle {
            switch `case` {
            case .capitalized: .damage(case: .capitalized)
            case .lowercased: .damage(case: .lowercased)
            }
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

public extension Susceptible.FormatStyle {
    /// Converts between ``Susceptible`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Susceptible.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Susceptible) -> AttributedString {
            var attributed: AttributedString
            switch value {
            case let .choice(choices, count):
                let choices = choices
                    .sorted()
                    .formatted(.list(memberStyle: style.attributed, type: .or).locale(style.locale))
                attributed = if count == 1 {
                    choices
                } else {
                    AttributedString(
                        localized: "\(count.formatted(.number.locale(style.locale))) of \(choices)",
                        bundle: .module,
                        locale: style.locale,
                    )
                }
            case let .condition(condition):
                attributed = condition.formatted(style.condition.locale(style.locale).attributed)
            case let .damage(damage):
                attributed = damage.formatted(style.damage.locale(style.locale).attributed)
            case let .susceptible(susceptible, preNote, note, isConditional):
                attributed = susceptible.formatted(
                    .susceptibles(memberStyle: style, width: isConditional ? .standard : .narrow)
                        .locale(style.locale)
                        .attributed,
                )

                if let preNote {
                    attributed = MarkupFormatStyle(locale: style.locale).attributed.format(preNote) + " " + attributed
                }

                if let note {
                    attributed += " "
                    attributed += MarkupFormatStyle(locale: style.locale).attributed.format(note)
                }
            case let .special(special):
                attributed = MarkupFormatStyle(locale: style.locale).attributed.format(special)
            }

            attributed.susceptible = value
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
    func format(_ value: Susceptible) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Susceptible.FormatStyle {
    /// Returns a format style to format a susceptibility.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    /// - Returns: Formatted value.
    static func susceptible(case: Self.Case = .capitalized) -> Self {
        Self(case: `case`)
    }
}

public extension Susceptible {
    /// Converts between collections of ``Susceptible`` values and their textual representations.
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle, Sendable
        where Base.Element == Susceptible
    {
        /// Format style to use for values.
        public private(set) var memberStyle: Susceptible.FormatStyle

        /// The size of the list.
        typealias Width = Foundation.ListFormatStyle<Foundation.StringStyle, [String]>.Width

        /// The size of the list.
        fileprivate var width: Width

        /// The locale of the format style.
        public var locale: Locale

        fileprivate init(memberStyle: Susceptible.FormatStyle,
                         width: Width = .narrow,
                         locale: Locale = .autoupdatingCurrent)
        {
            self.memberStyle = memberStyle
            self.width = width
            self.locale = locale
        }

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: Susceptible.FormatStyle,
                    locale: Locale = .autoupdatingCurrent)
        {
            self.memberStyle = memberStyle
            width = .narrow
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

public extension Susceptible.ListFormatStyle {
    /// Converts between lists of ``Susceptible`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Susceptible.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            value
                .sorted()
                .chunked { a, b in
                    switch (a, b) {
                    case (.condition, .condition): true
                    case (.damage, .damage): true
                    case (.susceptible, .susceptible): false
                    case (.special, .special): false
                    default: false
                    }
                }
                .map { susceptible in
                    susceptible
                        .map { susceptible in
                            susceptible.formatted(style.memberStyle.locale(style.locale).attributed)
                        }
                        .formatted(.list(type: .and, width: style.width).locale(style.locale))
                }
                .reduce(into: AttributedString()) { partialResult, attributedSusceptible in
                    if !partialResult.characters.isEmpty {
                        partialResult += AttributedString(localized: "; ", bundle: .module, locale: style.locale)
                    }
                    partialResult += attributedSusceptible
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
    func format(_ value: Base) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle {
    /// Returns a format style to format collections of susceptibilities.
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    ///   - width: The size of the list.
    /// - Returns: Format style.
    fileprivate static func susceptibles<Base>(memberStyle: Susceptible.FormatStyle,
                                               width: Self.Width = .narrow)
        -> Self
        where Self == Susceptible.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle, width: width)
    }

    /// Returns a format style to format collections of susceptibilities.
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func susceptibles<Base>(memberStyle: Susceptible.FormatStyle) -> Self
        where Self == Susceptible.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format collections of susceptibilities.
    /// - Parameters:
    ///   - case: How to capitalize the formatted condition or damage type.
    /// - Returns: Format style.
    static func susceptibles<Base>(case: Susceptible.FormatStyle.Case = .capitalized) -> Self
        where Self == Susceptible.ListFormatStyle<Base>
    {
        Self(memberStyle: Susceptible.FormatStyle(case: `case`))
    }
}
