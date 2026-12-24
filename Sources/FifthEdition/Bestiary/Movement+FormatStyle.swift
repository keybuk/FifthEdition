//
//  Movement+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/12/26.
//

import Foundation

public extension Movement {
    /// Converts between ``Movement`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// Movement.fly
        ///     .formatted(.movement(case: .capitalized))
        /// // "Fly"
        ///
        /// Movement.fly
        ///     .formatted(.movement(case: .lowercased))
        /// // "fly"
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

public extension Movement.FormatStyle {
    /// Converts between ``Movement`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Movement.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Movement) -> AttributedString {
            // Capitalization of English game term not localized.
            var attributed = switch style.case {
            case .capitalized: AttributedString(value.rawValue.capitalized)
            case .lowercased: AttributedString(value.rawValue.lowercased())
            }

            attributed.movement = value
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
    func format(_ value: Movement) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Movement.FormatStyle {
    /// Returns a format style to format an movement.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    /// - Returns: Formatted value.
    static func movement(case: Self.Case = .capitalized) -> Self {
        Self(case: `case`)
    }
}
