//
//  Condition+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/7/26.
//

import Foundation

public extension Condition {
    /// Converts between ``Condition`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// Condition.blinded
        ///     .formatted(.condition(case: .capitalized))
        /// // "Blinded"
        ///
        /// Condition.blinded
        ///     .formatted(.condition(case: .lowercased))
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

public extension Condition.FormatStyle {
    /// Converts between ``Condition`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        public private(set) var style: Condition.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Condition) -> AttributedString {
            var attributed = if Condition(option: value.rawValue) != nil {
                // Capitalization of English game term not localized.
                switch style.case {
                case .capitalized: AttributedString(value.rawValue.capitalized)
                case .lowercased: AttributedString(value.rawValue.lowercased())
                }
            } else {
                // A name from another source is written as its author capitalized it.
                AttributedString(value.rawValue)
            }

            attributed.condition = value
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
    func format(_ value: Condition) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Condition.FormatStyle {
    /// Returns a format style to format a condition.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    /// - Returns: Formatted value.
    static func condition(case: Self.Case = .capitalized) -> Self {
        Self(case: `case`)
    }
}
