//
//  MarkupFormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation

/// Converts strings containing inline markup into their textual representations.
///
/// Parses the markup described in <doc:Markup> as ``Foundation/AttributedString/init(markup:locale:)`` does, for use
/// where a format style is expected. Each tag is replaced by its display text:
/// ```swift
/// MarkupFormatStyle().format("with {@spell mage armor}")
/// // "with mage armor"
/// ```
///
/// Use ``attributed`` to also record what each tag meant in the attributes of its text.
///
/// Since formatting cannot fail, a string that uses a tag that is not known is formatted as written.
public struct MarkupFormatStyle: FormatStyle, Sendable {
    /// The locale of the format style.
    public var locale: Locale

    /// Creates a format style.
    ///
    /// - Parameter locale: The locale of the format style.
    public init(locale: Locale = .autoupdatingCurrent) {
        self.locale = locale
    }

    /// Formats a value, using this style.
    public func format(_ value: String) -> String {
        String(attributed.format(value).characters)
    }

    /// Modifies the format style to use the specified locale.
    public func locale(_ locale: Locale) -> Self {
        var new = self
        new.locale = locale
        return new
    }

    /// Returns an equivalent attributed format style.
    public var attributed: Attributed {
        Attributed(style: self)
    }
}

public extension MarkupFormatStyle {
    /// Converts strings containing inline markup into their attributed textual representations.
    struct Attributed: FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: MarkupFormatStyle

        /// Formats a value, using this style.
        public func format(_ value: String) -> AttributedString {
            (try? AttributedString(markup: value, locale: style.locale)) ?? AttributedString(value)
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var new = self
            new.style = style.locale(locale)
            return new
        }
    }
}

public extension FormatStyle where Self == MarkupFormatStyle {
    /// Returns a format style to format a string containing inline markup.
    static var markup: Self {
        Self()
    }
}
