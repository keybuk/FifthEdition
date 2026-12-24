//
//  TrapType+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension TrapType {
    /// Converts between ``TrapType`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// TrapType.mechanical
    ///     .formatted(.trapType())
    /// // "Mechanical Trap"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// TrapType.mechanical
        ///     .formatted(.trapType(case: .capitalized))
        /// // "Mechanical Trap"
        ///
        /// TrapType.mechanical
        ///     .formatted(.trapType(case: .firstCapitalized))
        /// // "Mechanical trap"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word, as in 2024 books.
            case capitalized

            /// Capitalize only the first word, as in 2014 books.
            case firstCapitalized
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

public extension TrapType.FormatStyle {
    /// Converts between ``TrapType`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: TrapType.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: TrapType) -> AttributedString {
            // Capitalization of English game term not localized.
            var attributed = switch style.case {
            case .capitalized: AttributedString(value.rawValue)
            case .firstCapitalized: AttributedString(value.rawValue.prefix(1) + value.rawValue.dropFirst().lowercased())
            }

            attributed.trapType = value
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
    func format(_ value: TrapType) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == TrapType.FormatStyle {
    /// Returns a format style to format the type of a trap.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    /// - Returns: Format style.
    static func trapType(case: Self.Case = .capitalized) -> Self {
        Self(case: `case`)
    }
}
