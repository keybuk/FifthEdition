//
//  CustomProperty+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation

public extension CustomProperty {
    /// Converts between ``CustomProperty`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// CustomProperty.string("{@creature Spider|MM}")
    ///     .formatted(.customProperty)
    /// // "Spider"
    ///
    /// CustomProperty.boolean(true)
    ///     .formatted(.customProperty)
    /// // "Yes"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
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

    /// Returns a formatted value.
    func formatted() -> String {
        formatted(FormatStyle())
    }

    /// Returns a value formatted using the specified style.
    func formatted<S: Foundation.FormatStyle>(_ style: S) -> S.FormatOutput where S.FormatInput == Self {
        style.format(self)
    }
}

public extension CustomProperty.FormatStyle {
    /// Converts between ``CustomProperty`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: CustomProperty.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: CustomProperty) -> AttributedString {
            var attributed = switch value {
            case let .boolean(boolean):
                if boolean {
                    AttributedString(localized: "Yes", bundle: .module, locale: style.locale)
                } else {
                    AttributedString(localized: "No", bundle: .module, locale: style.locale)
                }
            case let .number(number): AttributedString(number.formatted(.number.locale(style.locale)))
            case let .string(string): string.formatted(.markup.attributed.locale(style.locale))
            }
            attributed.customProperty = value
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
    func format(_ value: CustomProperty) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == CustomProperty.FormatStyle {
    /// Returns a format style to format the value of a property that homebrew has under a name of its own.
    static var customProperty: Self {
        Self()
    }
}
