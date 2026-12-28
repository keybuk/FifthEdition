//
//  Adventure+Level+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation

public extension Adventure.Level {
    /// Converts between ``Adventure/Level`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Adventure.Level.range(1...5)
    ///     .formatted(.adventureLevel())
    /// // "Levels 1–5"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// Whether to say that the numbers are levels.
        ///
        /// This has no effect on ``Adventure/Level/special(_:)``.
        ///
        /// For example:
        /// ```swift
        /// Adventure.Level.range(1...5)
        ///     .formatted(.adventureLevel(label: .shown))
        /// // "Levels 1–5"
        ///
        /// Adventure.Level.range(1...5)
        ///     .formatted(.adventureLevel(label: .hidden))
        /// // "1–5"
        /// ```
        public enum Label: String, CaseIterable, Codable, Sendable {
            /// Say that the numbers are levels, as on the cover of an adventure.
            case shown

            /// Give only the numbers, as in a column of levels.
            case hidden
        }

        /// Whether to say that the numbers are levels.
        public var label: Label

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - label: Whether to say that the numbers are levels.
        ///   - locale: The locale of the format style.
        public init(label: Label = .shown, locale: Locale = .autoupdatingCurrent) {
            self.label = label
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

public extension Adventure.Level.FormatStyle {
    /// Converts between ``Adventure/Level`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Adventure.Level.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Adventure.Level) -> AttributedString {
            var attributed = switch value {
            case let .range(levels): style.text(of: levels)
            case let .special(text): AttributedString(text)
            }

            attributed.adventureLevel = value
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
    func format(_ value: Adventure.Level) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Adventure.Level.FormatStyle {
    /// Returns a format style to format the character levels that an adventure is for.
    ///
    /// - Parameters:
    ///   - label: Whether to say that the numbers are levels.
    /// - Returns: Format style.
    static func adventureLevel(label: Self.Label = .shown) -> Self {
        Self(label: label)
    }
}

private extension Adventure.Level.FormatStyle {
    /// Formats a range of levels.
    /// - Parameter levels: Levels to format.
    /// - Returns: The formatted levels, which are a single number when the range has only one.
    func text(of levels: ClosedRange<Int>) -> AttributedString {
        let min = levels.lowerBound.formatted(.number.locale(locale))
        let max = levels.upperBound.formatted(.number.locale(locale))
        return switch (label, levels.count == 1) {
        case (.shown, true): AttributedString(localized: "Level \(min)", bundle: .module, locale: locale)
        case (.shown, false): AttributedString(localized: "Levels \(min)–\(max)", bundle: .module, locale: locale)
        case (.hidden, true): AttributedString(min)
        case (.hidden, false): AttributedString(localized: "\(min)–\(max)", bundle: .module, locale: locale)
        }
    }
}
