//
//  Contents+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation

public extension Contents {
    /// Converts between ``Contents`` values and their textual representations.
    ///
    /// The headings within the entry are not included.
    ///
    /// For example:
    /// ```swift
    /// Contents("Step-by-Step Characters", ordinal: .chapter(1))
    ///     .formatted(.contents())
    /// // "Chapter 1: Step-by-Step Characters"
    ///
    /// Contents("Introduction")
    ///     .formatted(.contents())
    /// // "Introduction"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// Format style to use for the type and ordinal.
        public var ordinalStyle: Ordinal.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - ordinalStyle: Format style to use for the type and ordinal.
        ///   - locale: The locale of the format style.
        public init(ordinalStyle: Ordinal.FormatStyle = .ordinal(), locale: Locale = .autoupdatingCurrent) {
            self.ordinalStyle = ordinalStyle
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

public extension Contents.FormatStyle {
    /// Converts between ``Contents`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Contents.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Contents) -> AttributedString {
            let name = AttributedString(value.name)
            let ordinal = value.ordinal?.formatted(style.ordinalStyle.attributed.locale(style.locale))
            var attributed = if let ordinal {
                AttributedString(localized: "\(ordinal): \(name)", bundle: .module, locale: style.locale)
            } else {
                name
            }

            attributed.contents = value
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
    func format(_ value: Contents) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Contents.FormatStyle {
    /// Returns a format style to format the name of an entry in the table of contents, with its type and ordinal.
    ///
    /// - Parameters:
    ///   - ordinalStyle: Format style to use for the type and ordinal.
    /// - Returns: Format style.
    static func contents(ordinalStyle: Ordinal.FormatStyle = .ordinal()) -> Self {
        Self(ordinalStyle: ordinalStyle)
    }
}
