//
//  VehicleUpgradeType+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension VehicleUpgradeType {
    /// Converts between ``VehicleUpgradeType`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// VehicleUpgradeType.shipHull
    ///     .formatted(.vehicleUpgradeType())
    /// // "Ship Upgrade, Hull"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// VehicleUpgradeType.shipHull
        ///     .formatted(.vehicleUpgradeType(case: .capitalized))
        /// // "Ship Upgrade, Hull"
        ///
        /// VehicleUpgradeType.shipHull
        ///     .formatted(.vehicleUpgradeType(case: .firstCapitalized))
        /// // "Ship upgrade, hull"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word, as in 2024 books.
            case capitalized

            /// Capitalize only the first word, as in 2014 books.
            case firstCapitalized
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

public extension VehicleUpgradeType.FormatStyle {
    /// Converts between ``VehicleUpgradeType`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: VehicleUpgradeType.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: VehicleUpgradeType) -> AttributedString {
            // Capitalization of English game term not localized.
            var attributed = switch style.case {
            case .capitalized: AttributedString(value.rawValue)
            case .firstCapitalized: AttributedString(value.rawValue.prefix(1) + value.rawValue.dropFirst().lowercased())
            }

            attributed.vehicleUpgradeType = value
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
    func format(_ value: VehicleUpgradeType) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == VehicleUpgradeType.FormatStyle {
    /// Returns a format style to format what an upgrade to a vehicle is for.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    /// - Returns: Format style.
    static func vehicleUpgradeType(case: Self.Case = .capitalized) -> Self {
        Self(case: `case`)
    }
}

public extension VehicleUpgradeType {
    /// Converts between collections of ``VehicleUpgradeType`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// ([.shipWeapon, .shipHull] as Set<VehicleUpgradeType>)
    ///     .formatted(.vehicleUpgradeTypes())
    /// // "Ship Upgrade, Hull or Ship Upgrade, Weapon"
    /// ```
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle,
        Sendable where Base.Element == VehicleUpgradeType
    {
        /// Format style to use for values.
        public private(set) var memberStyle: VehicleUpgradeType.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: VehicleUpgradeType.FormatStyle, locale: Locale = .autoupdatingCurrent) {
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

public extension VehicleUpgradeType.ListFormatStyle {
    /// Converts between collections of ``VehicleUpgradeType`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: VehicleUpgradeType.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            value.sorted()
                .map { $0.formatted(style.memberStyle.locale(style.locale).attributed) }
                .formatted(.list(type: .or).locale(style.locale))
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
    /// Returns a format style to format what an upgrade to a vehicle is for.
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func vehicleUpgradeTypes<Base>(memberStyle: VehicleUpgradeType.FormatStyle) -> Self
        where Self == VehicleUpgradeType.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format what an upgrade to a vehicle is for.
    /// - Returns: Format style.
    static func vehicleUpgradeTypes<Base>() -> Self where Self == VehicleUpgradeType.ListFormatStyle<Base> {
        Self(memberStyle: VehicleUpgradeType.FormatStyle())
    }
}
