//
//  Vehicle+Cargo+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Vehicle.Cargo {
    /// Converts between ``Vehicle/Cargo`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Vehicle.Cargo.tons(150)
    ///     .formatted(.vehicleCargo)
    /// // "150 tons"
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

public extension Vehicle.Cargo.FormatStyle {
    /// Converts between ``Vehicle/Cargo`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Vehicle.Cargo.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Vehicle.Cargo) -> AttributedString {
            var attributed = switch value {
            case let .special(text): AttributedString(text)
            case let .tons(tons):
                // ½ ton, 1 ton, 1½ tons
                if tons > 1 {
                    AttributedString(localized: "\(style.fraction(tons)) tons", bundle: .module, locale: style.locale)
                } else {
                    AttributedString(localized: "\(style.fraction(tons)) ton", bundle: .module, locale: style.locale)
                }
            }

            attributed.vehicleCargo = value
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
    func format(_ value: Vehicle.Cargo) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Vehicle.Cargo.FormatStyle {
    /// Returns a format style to format how much cargo a vehicle carries.
    static var vehicleCargo: Self {
        Self()
    }
}

private extension Vehicle.Cargo.FormatStyle {
    /// Formats a number of tons.
    /// - Parameter value: Number to format.
    /// - Returns: The formatted number.
    func fraction(_ value: Double) -> String {
        value.formattedWithFraction(locale: locale) ?? value.formatted(.number.locale(locale))
    }
}
