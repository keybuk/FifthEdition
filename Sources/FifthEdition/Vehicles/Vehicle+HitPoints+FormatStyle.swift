//
//  Vehicle+HitPoints+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Vehicle.HitPoints {
    /// Converts between ``Vehicle/HitPoints`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Vehicle.HitPoints(300, damageThreshold: 15)
    ///     .formatted(.vehicleHitPoints())
    /// // "300 (damage threshold 15)"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// Whether the hit points are of one thing, or of each of several.
        ///
        /// For example:
        /// ```swift
        /// Vehicle.HitPoints(50)
        ///     .formatted(.vehicleHitPoints(quantity: .each))
        /// // "50 each"
        ///
        /// Vehicle.HitPoints(50)
        ///     .formatted(.vehicleHitPoints(quantity: .one))
        /// // "50"
        /// ```
        public enum Quantity: String, CaseIterable, Codable, Sendable {
            /// Say that the hit points are of each, as for the ballistas of a ship.
            case each

            /// Write only the number of hit points, as for its hull.
            case one
        }

        /// Whether the hit points are of one thing, or of each of several.
        public var quantity: Quantity

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - quantity: Whether the hit points are of one thing, or of each of several.
        ///   - locale: The locale of the format style.
        public init(quantity: Quantity = .one, locale: Locale = .autoupdatingCurrent) {
            self.quantity = quantity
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

public extension Vehicle.HitPoints.FormatStyle {
    /// Converts between ``Vehicle/HitPoints`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Vehicle.HitPoints.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Vehicle.HitPoints) -> AttributedString {
            let hitPoints = value.hitPoints.formatted(.number.locale(style.locale))
            var attributed = switch style.quantity {
            case .each: style.localized("\(hitPoints) each")
            case .one: AttributedString(hitPoints)
            }

            var thresholds: [AttributedString] = []
            if let damageThreshold = value.damageThreshold {
                let threshold = damageThreshold.formatted(.number.locale(style.locale))
                thresholds.append(style.localized("damage threshold \(threshold)"))
            }
            if let mishapThreshold = value.mishapThreshold {
                let threshold = mishapThreshold.formatted(.number.locale(style.locale))
                thresholds.append(style.localized("mishap threshold \(threshold)"))
            }
            if !thresholds.isEmpty {
                let thresholds = thresholds.formatted(.list(type: .and, width: .narrow).locale(style.locale))
                attributed = style.localized("\(attributed) (\(thresholds))")
            }

            if let note = value.note {
                let note = note.formatted(.markup.attributed.locale(style.locale))
                attributed = style.localized("\(attributed); \(note)")
            }

            attributed.vehicleHitPoints = value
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
    func format(_ value: Vehicle.HitPoints) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Vehicle.HitPoints.FormatStyle {
    /// Returns a format style to format the hit points of a vehicle.
    ///
    /// - Parameters:
    ///   - quantity: Whether the hit points are of one thing, or of each of several.
    /// - Returns: Format style.
    static func vehicleHitPoints(quantity: Self.Quantity = .one) -> Self {
        Self(quantity: quantity)
    }
}

private extension Vehicle.HitPoints.FormatStyle {
    /// Localizes a string in the locale of the format style.
    /// - Parameter key: String to localize.
    /// - Returns: The localized string.
    func localized(_ key: String.LocalizationValue) -> AttributedString {
        AttributedString(localized: key, bundle: .module, locale: locale)
    }
}
