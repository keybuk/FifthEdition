//
//  VehicleTerrain+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension VehicleTerrain {
    /// Converts between ``VehicleTerrain`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// VehicleTerrain.sea
    ///     .formatted(.vehicleTerrain())
    /// // "Sea"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// VehicleTerrain.sea
        ///     .formatted(.vehicleTerrain(case: .capitalized))
        /// // "Sea"
        ///
        /// VehicleTerrain.sea
        ///     .formatted(.vehicleTerrain(case: .lowercased))
        /// // "sea"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word, as in 2024 books.
            case capitalized

            /// Use lowercase, as in 2014 books.
            case lowercased
        }

        /// How to capitalize the formatted value.
        public var `case`: Case

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the formatted value.
        ///   - locale: The locale of the format style.
        public init(case: Case = .capitalized, locale: Locale = .autoupdatingCurrent) {
            self.case = `case`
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

public extension VehicleTerrain.FormatStyle {
    /// Converts between ``VehicleTerrain`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: VehicleTerrain.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: VehicleTerrain) -> AttributedString {
            // Capitalization of English game term not localized.
            var attributed = switch style.case {
            case .capitalized: AttributedString(value.rawValue.capitalized)
            case .lowercased: AttributedString(value.rawValue)
            }

            attributed.vehicleTerrain = value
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
    func format(_ value: VehicleTerrain) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == VehicleTerrain.FormatStyle {
    /// Returns a format style to format where a vehicle travels.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    /// - Returns: Format style.
    static func vehicleTerrain(case: Self.Case = .capitalized) -> Self {
        Self(case: `case`)
    }
}

public extension VehicleTerrain {
    /// Converts between collections of ``VehicleTerrain`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// ([.space, .sea] as Set<VehicleTerrain>)
    ///     .formatted(.vehicleTerrains())
    /// // "Sea and Space"
    /// ```
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle, Sendable where Base.Element == VehicleTerrain {
        /// Format style to use for values.
        public private(set) var memberStyle: VehicleTerrain.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: VehicleTerrain.FormatStyle, locale: Locale = .autoupdatingCurrent) {
            self.memberStyle = memberStyle
            self.locale = locale
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var new = self
            new.locale = locale
            return new
        }
    }
}

public extension VehicleTerrain.ListFormatStyle {
    /// Converts between collections of ``VehicleTerrain`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: VehicleTerrain.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            value.sorted()
                .map { $0.formatted(style.memberStyle.locale(style.locale).attributed) }
                .formatted(.list(type: .and).locale(style.locale))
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
    func format(_ value: Base) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle {
    /// Returns a format style to format collections of terrains.
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func vehicleTerrains<Base>(memberStyle: VehicleTerrain.FormatStyle) -> Self
        where Self == VehicleTerrain.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format collections of terrains.
    /// - Returns: Format style.
    static func vehicleTerrains<Base>() -> Self where Self == VehicleTerrain.ListFormatStyle<Base> {
        Self(memberStyle: VehicleTerrain.FormatStyle())
    }
}
