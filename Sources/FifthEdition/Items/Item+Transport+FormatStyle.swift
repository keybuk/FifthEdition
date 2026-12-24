//
//  Item+Transport+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Item.Transport {
    /// Converts between ``Item/Transport`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Item.Transport(carryingCapacity: 480, speed: 60)
    ///     .formatted(.itemTransport())
    /// // "Speed 60 ft., Carrying Capacity 480 lb."
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the coins of a price.
        ///
        /// For example:
        /// ```swift
        /// Item.Transport(travelCost: 100)
        ///     .formatted(.itemTransport(case: .uppercased))
        /// // "1 GP per mile per passenger"
        ///
        /// Item.Transport(travelCost: 100)
        ///     .formatted(.itemTransport(case: .lowercased))
        /// // "1 gp per mile per passenger"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Use uppercase, as in 2024 books.
            case uppercased

            /// Use lowercase, as in 2014 books.
            case lowercased
        }

        /// How to capitalize the coins of a price.
        public var `case`: Case

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the coins of a price.
        ///   - locale: The locale of the format style.
        public init(case: Case = .uppercased, locale: Locale = .autoupdatingCurrent) {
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

public extension Item.Transport.FormatStyle {
    /// Converts between ``Item/Transport`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Item.Transport.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Item.Transport) -> AttributedString {
            let parts = style.parts(of: value)
            let separator = AttributedString(localized: ", ", bundle: .module, locale: style.locale)
            var attributed = parts.dropFirst().reduce(parts.first ?? AttributedString()) { $0 + separator + $1 }

            attributed.itemTransport = value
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
    func format(_ value: Item.Transport) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Item.Transport.FormatStyle {
    /// Returns a format style to format how a mount or a vehicle carries people and things.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the coins of a price.
    /// - Returns: Format style.
    static func itemTransport(case: Self.Case = .uppercased) -> Self {
        Self(case: `case`)
    }
}

private extension Item.Transport.FormatStyle {
    /// Returns each part of a value that isn't `nil`, in the order of the books' tables.
    /// - Parameter value: Value to format.
    /// - Returns: The formatted parts.
    func parts(of value: Item.Transport) -> [AttributedString] {
        let number: IntegerFormatStyle<Int> = .number.locale(locale)
        let costStyle: Item.Cost.FormatStyle = switch `case` {
        case .uppercased: .itemCost(case: .uppercased)
        case .lowercased: .itemCost(case: .lowercased)
        }
        return [
            value.speed.map { localized("Speed \($0.formatted(number)) ft.") },
            value.milesPerHour.map { localized("Speed \(fraction($0)) mph") },
            value.carryingCapacity.map { localized("Carrying Capacity \($0.formatted(number)) lb.") },
            value.travelCost.map { cost in
                let cost = Item.Cost.copper(Double(cost)).formatted(costStyle.locale(locale))
                return localized("\(cost) per mile per passenger")
            },
            value.shippingCost.map { cost in
                let cost = Item.Cost.copper(Double(cost)).formatted(costStyle.locale(locale))
                return localized("\(cost) per 100 pounds per mile")
            },
            value.crew.map { crew in
                let lowerBound = crew.lowerBound.formatted(number)
                return if crew.count == 1 {
                    localized("Crew \(lowerBound)")
                } else {
                    localized("Crew \("\(lowerBound)–\(crew.upperBound.formatted(number))")")
                }
            },
            value.passengers.map { passengers in
                let count = passengers.formatted(number)
                return passengers == 1 ? localized("\(count) passenger") : localized("\(count) passengers")
            },
            value.cargo.map { cargo in
                let count = fraction(cargo)
                return cargo == 1 ? localized("\(count) ton of cargo") : localized("\(count) tons of cargo")
            },
            value.armorClass.map { localized("AC \($0.formatted(number))") },
            value.hitPoints.map { localized("HP \($0.formatted(number))") },
            value.damageThreshold.map { localized("Damage Threshold \($0.formatted(number))") },
        ].compactMap(\.self)
    }

    /// Formats a number that may have a fraction.
    /// - Parameter value: Number to format.
    /// - Returns: The formatted number.
    func fraction(_ value: Double) -> String {
        value.formattedWithFraction(locale: locale) ?? value.formatted(.number.locale(locale))
    }

    /// Returns text in the locale of the format style.
    /// - Parameter text: Text to localize.
    /// - Returns: The localized text.
    func localized(_ text: String.LocalizationValue) -> AttributedString {
        AttributedString(localized: text, bundle: .module, locale: locale)
    }
}
