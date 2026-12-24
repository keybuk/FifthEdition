//
//  VehicleStation+Cost+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension VehicleStation.Cost {
    /// Converts between ``VehicleStation/Cost`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// VehicleStation.Cost(.copper(5000), note: "ballista")
    ///     .formatted(.vehicleStationCost())
    /// // "50 GP (ballista)"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to format the amount.
        public var cost: Item.Cost.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - cost: How to format the amount.
        ///   - locale: The locale of the format style.
        public init(cost: Item.Cost.FormatStyle = .itemCost(), locale: Locale = .autoupdatingCurrent) {
            self.cost = cost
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

public extension VehicleStation.Cost.FormatStyle {
    /// Converts between ``VehicleStation/Cost`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: VehicleStation.Cost.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: VehicleStation.Cost) -> AttributedString {
            let cost = value.cost?.formatted(style.cost.locale(style.locale).attributed) ?? AttributedString("—")
            var attributed = if let note = value.note {
                AttributedString(localized: "\(cost) (\(note))", bundle: .module, locale: style.locale)
            } else {
                cost
            }

            attributed.vehicleStationCost = value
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
    func format(_ value: VehicleStation.Cost) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == VehicleStation.Cost.FormatStyle {
    /// Returns a format style to format what a station of a vehicle costs.
    ///
    /// - Parameters:
    ///   - cost: How to format the amount.
    /// - Returns: Format style.
    static func vehicleStationCost(cost: Item.Cost.FormatStyle = .itemCost()) -> Self {
        Self(cost: cost)
    }
}

public extension VehicleStation.Cost {
    /// Converts between collections of ``VehicleStation/Cost`` values and their textual representations.
    ///
    /// The costs are listed in the order given.
    ///
    /// For example:
    /// ```swift
    /// [VehicleStation.Cost(.copper(5000), note: "ballista"), .init(.copper(500), note: "bolt")]
    ///     .formatted(.vehicleStationCosts())
    /// // "50 GP (ballista), 5 GP (bolt)"
    /// ```
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle,
        Sendable where Base.Element == VehicleStation.Cost
    {
        /// Format style to use for values.
        public private(set) var memberStyle: VehicleStation.Cost.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: VehicleStation.Cost.FormatStyle, locale: Locale = .autoupdatingCurrent) {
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

public extension VehicleStation.Cost.ListFormatStyle {
    /// Converts between collections of ``VehicleStation/Cost`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: VehicleStation.Cost.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            value
                .map { $0.formatted(style.memberStyle.locale(style.locale).attributed) }
                .formatted(.list(type: .and, width: .narrow).locale(style.locale))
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
    /// Returns a format style to format what a station of a vehicle and its ammunition cost.
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func vehicleStationCosts<Base>(memberStyle: VehicleStation.Cost.FormatStyle) -> Self
        where Self == VehicleStation.Cost.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format what a station of a vehicle and its ammunition cost.
    /// - Returns: Format style.
    static func vehicleStationCosts<Base>() -> Self where Self == VehicleStation.Cost.ListFormatStyle<Base> {
        Self(memberStyle: VehicleStation.Cost.FormatStyle())
    }
}
