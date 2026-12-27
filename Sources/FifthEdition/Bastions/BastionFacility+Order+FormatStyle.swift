//
//  BastionFacility+Order+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

public extension BastionFacility.Order {
    /// Converts between ``BastionFacility/Order`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// BastionFacility.Order.craft
    ///     .formatted(.bastionFacilityOrder)
    /// // "Craft"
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

public extension BastionFacility.Order.FormatStyle {
    /// Converts between ``BastionFacility/Order`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: BastionFacility.Order.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: BastionFacility.Order) -> AttributedString {
            var attributed = if BastionFacility.Order(option: value.rawValue) != nil {
                // Capitalization of English game term not localized.
                AttributedString(value.rawValue.capitalized)
            } else {
                // Orders used by homebrew are printed as they are written.
                AttributedString(value.rawValue)
            }

            attributed.bastionFacilityOrder = value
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
    func format(_ value: BastionFacility.Order) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == BastionFacility.Order.FormatStyle {
    /// Returns a format style to format an order for the hirelings of a facility.
    static var bastionFacilityOrder: Self {
        Self()
    }
}

public extension BastionFacility.Order {
    /// Converts between collections of ``BastionFacility/Order`` values and their textual representations.
    ///
    /// The orders are listed by name.
    ///
    /// For example:
    /// ```swift
    /// ([.trade, .craft] as Set<BastionFacility.Order>)
    ///     .formatted(.bastionFacilityOrders())
    /// // "Craft or Trade"
    /// ```
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle,
        Sendable where Base.Element == BastionFacility.Order
    {
        /// Format style to use for values.
        public private(set) var memberStyle: BastionFacility.Order.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: BastionFacility.Order.FormatStyle, locale: Locale = .autoupdatingCurrent) {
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

public extension BastionFacility.Order.ListFormatStyle {
    /// Converts between collections of ``BastionFacility/Order`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: BastionFacility.Order.ListFormatStyle<Base>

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
    /// Returns a format style to format collections of orders for the hirelings of a facility.
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func bastionFacilityOrders<Base>(memberStyle: BastionFacility.Order.FormatStyle) -> Self
        where Self == BastionFacility.Order.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format collections of orders for the hirelings of a facility.
    /// - Returns: Format style.
    static func bastionFacilityOrders<Base>() -> Self where Self == BastionFacility.Order.ListFormatStyle<Base> {
        Self(memberStyle: BastionFacility.Order.FormatStyle())
    }
}
