//
//  Vehicle+Dimensions+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Vehicle.Dimensions {
    /// Converts between ``Vehicle/Dimensions`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Vehicle.Dimensions(length: 90, width: 30)
    ///     .formatted(.vehicleDimensions())
    /// // "90 ft. by 30 ft."
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// What to put between the length and the width.
        ///
        /// For example:
        /// ```swift
        /// Vehicle.Dimensions(length: 90, width: 30)
        ///     .formatted(.vehicleDimensions(separator: .by))
        /// // "90 ft. by 30 ft."
        ///
        /// Vehicle.Dimensions(length: 90, width: 30)
        ///     .formatted(.vehicleDimensions(separator: .slash))
        /// // "90 ft./30 ft."
        /// ```
        public enum Separator: String, CaseIterable, Codable, Sendable {
            /// Put a word between them, as for a ship.
            case by

            /// Put a slash between them, as for the keel and beam of a spelljammer.
            case slash
        }

        /// What to put between the length and the width.
        public var separator: Separator

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - separator: What to put between the length and the width.
        ///   - locale: The locale of the format style.
        public init(separator: Separator = .by, locale: Locale = .autoupdatingCurrent) {
            self.separator = separator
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

public extension Vehicle.Dimensions.FormatStyle {
    /// Converts between ``Vehicle/Dimensions`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Vehicle.Dimensions.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Vehicle.Dimensions) -> AttributedString {
            let length = value.length.formatted(.number.locale(style.locale))
            let width = value.width.formatted(.number.locale(style.locale))
            var attributed = switch style.separator {
            case .by:
                AttributedString(localized: "\(length) ft. by \(width) ft.", bundle: .module, locale: style.locale)
            case .slash:
                AttributedString(localized: "\(length) ft./\(width) ft.", bundle: .module, locale: style.locale)
            }

            attributed.vehicleDimensions = value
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
    func format(_ value: Vehicle.Dimensions) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Vehicle.Dimensions.FormatStyle {
    /// Returns a format style to format how long and wide a vehicle is.
    ///
    /// - Parameters:
    ///   - separator: What to put between the length and the width.
    /// - Returns: Format style.
    static func vehicleDimensions(separator: Self.Separator = .by) -> Self {
        Self(separator: separator)
    }
}
