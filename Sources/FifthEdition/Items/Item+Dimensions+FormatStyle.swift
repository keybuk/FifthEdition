//
//  Item+Dimensions+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Item.Dimensions {
    /// Converts between ``Item/Dimensions`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Item.Dimensions(length: 5, width: 2, thickness: 0.5)
    ///     .formatted(.itemDimensions)
    /// // "5 in. long × 2 in. wide × ½ in. thick"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - locale: The locale of the format style.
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

public extension Item.Dimensions.FormatStyle {
    /// Converts between ``Item/Dimensions`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Item.Dimensions.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Item.Dimensions) -> AttributedString {
            let parts: [AttributedString] = [
                value.length.map { length in
                    AttributedString(
                        localized: "\(style.fraction(length)) in. long",
                        bundle: .module,
                        locale: style.locale,
                    )
                },
                value.width.map { width in
                    AttributedString(
                        localized: "\(style.fraction(width)) in. wide",
                        bundle: .module,
                        locale: style.locale,
                    )
                },
                value.thickness.map { thickness in
                    AttributedString(
                        localized: "\(style.fraction(thickness)) in. thick",
                        bundle: .module,
                        locale: style.locale,
                    )
                },
            ].compactMap(\.self)
            let separator = AttributedString(localized: " × ", bundle: .module, locale: style.locale)
            var attributed = parts.dropFirst().reduce(parts.first ?? AttributedString()) { $0 + separator + $1 }

            attributed.itemDimensions = value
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
    func format(_ value: Item.Dimensions) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Item.Dimensions.FormatStyle {
    /// Returns a format style to format the size of an item.
    static var itemDimensions: Self {
        Self()
    }
}

private extension Item.Dimensions.FormatStyle {
    /// Formats a number of inches.
    /// - Parameter value: Number to format.
    /// - Returns: The formatted number.
    func fraction(_ value: Double) -> String {
        value.formattedWithFraction(locale: locale) ?? value.formatted(.number.locale(locale))
    }
}
