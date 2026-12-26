//
//  DeityTitleFormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation

/// Converts between the titles of deities and their textual representations.
///
/// Each word of the title is capitalized, other than short ones such as "of", as in the heading above a deity.
///
/// For example:
/// ```swift
/// "God of justice".formatted(.deityTitle)
/// // "God of Justice"
/// ```
public struct DeityTitleFormatStyle: FormatStyle, Sendable {
    /// The locale of the format style.
    public var locale: Locale

    /// Creates a format style.
    ///
    /// - Parameter locale: The locale of the format style.
    public init(locale: Locale = .autoupdatingCurrent) {
        self.locale = locale
    }

    /// Modifies the format style to use the specified locale.
    public func locale(_ locale: Locale) -> Self {
        var new = self
        new.locale = locale
        return new
    }
}

public extension DeityTitleFormatStyle {
    /// Converts between the titles of deities and their attributed textual representations.
    struct Attributed: FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: DeityTitleFormatStyle

        /// Formats a value, using this style.
        public func format(_ value: String) -> AttributedString {
            // Capitalization of English game term not localized.
            var attributed = AttributedString(value).titleCased
            attributed.deityTitle = value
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
    func format(_ value: String) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == DeityTitleFormatStyle {
    /// Returns a format style to format the title of a deity.
    static var deityTitle: Self {
        Self()
    }
}
