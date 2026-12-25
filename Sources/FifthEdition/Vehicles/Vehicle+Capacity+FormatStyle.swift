//
//  Vehicle+Capacity+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Vehicle.Capacity {
    /// Converts between ``Vehicle/Capacity`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Vehicle.Capacity(crew: 20, passengers: 10)
    ///     .formatted(.vehicleCapacity)
    /// // "20 crew, 10 passengers"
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

public extension Vehicle.Capacity.FormatStyle {
    /// Converts between ``Vehicle/Capacity`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Vehicle.Capacity.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Vehicle.Capacity) -> AttributedString {
            var parts: [AttributedString] = []
            if let crew = value.crew {
                let count = crew.formatted(.number.locale(style.locale))
                let part = if let note = value.crewNote {
                    style.localized("\(count) crew \(note.formatted(.markup.attributed.locale(style.locale)))")
                } else {
                    style.localized("\(count) crew")
                }
                parts.append(part)
            }
            if let passengers = value.passengers {
                let count = passengers.formatted(.number.locale(style.locale))
                let part = if passengers == 1 {
                    style.localized("\(count) passenger")
                } else {
                    style.localized("\(count) passengers")
                }
                parts.append(part)
            }

            var attributed = parts.formatted(.list(type: .and, width: .narrow).locale(style.locale))
            attributed.vehicleCapacity = value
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
    func format(_ value: Vehicle.Capacity) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Vehicle.Capacity.FormatStyle {
    /// Returns a format style to format how many creatures a vehicle carries.
    static var vehicleCapacity: Self {
        Self()
    }
}

private extension Vehicle.Capacity.FormatStyle {
    /// Localizes a string in the locale of the format style.
    /// - Parameter key: String to localize.
    /// - Returns: The localized string.
    func localized(_ key: String.LocalizationValue) -> AttributedString {
        AttributedString(localized: key, bundle: .module, locale: locale)
    }
}
