//
//  Item+Cost+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Item.Cost {
    /// Converts between ``Item/Cost`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Item.Cost.copper(1550)
    ///     .formatted(.itemCost())
    /// // "15 GP, 5 SP"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the coins.
        ///
        /// For example:
        /// ```swift
        /// Item.Cost.copper(1500)
        ///     .formatted(.itemCost(case: .uppercased))
        /// // "15 GP"
        ///
        /// Item.Cost.copper(1500)
        ///     .formatted(.itemCost(case: .lowercased))
        /// // "15 gp"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Use uppercase, as in 2024 books.
            case uppercased

            /// Use lowercase, as in 2014 books.
            case lowercased
        }

        /// How to capitalize the coins.
        public var `case`: Case

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the coins.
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

public extension Item.Cost.FormatStyle {
    /// Converts between ``Item/Cost`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Item.Cost.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Item.Cost) -> AttributedString {
            let number: FloatingPointFormatStyle<Double> = .number.locale(style.locale)
            var attributed = switch value {
            case let .copper(copper):
                // 1,550 copper pieces are 15 gold pieces and 5 silver pieces.
                style.coins(for: copper)
                    .map { coin, count in
                        // Capitalization of English game term not localized.
                        let coin = switch style.case {
                        case .uppercased: coin.uppercased()
                        case .lowercased: coin
                        }
                        return AttributedString(
                            localized: "\(count.formatted(number)) \(coin)",
                            bundle: .module,
                            locale: style.locale,
                        )
                    }
                    .reduce(nil) { attributed, coins in
                        guard let attributed else { return coins }
                        return attributed + AttributedString(localized: ", ", bundle: .module, locale: style.locale) +
                            coins
                    } ?? AttributedString()
            case let .multiple(multiplier):
                AttributedString(
                    localized: "base value ×\(multiplier.formatted(number))",
                    bundle: .module,
                    locale: style.locale,
                )
            }

            attributed.itemCost = value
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
    func format(_ value: Item.Cost) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Item.Cost.FormatStyle {
    /// Returns a format style to format what an item costs.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the coins.
    /// - Returns: Format style.
    static func itemCost(case: Self.Case = .uppercased) -> Self {
        Self(case: `case`)
    }
}

private extension Item.Cost.FormatStyle {
    /// Returns the largest coins that make an amount.
    /// - Parameter copper: Amount in copper pieces.
    /// - Returns: Abbreviation of each coin that is needed, and how many, or no gold when the amount is nothing.
    func coins(for copper: Double) -> [(coin: String, amount: Double)] {
        guard copper != 0 else { return [("gp", 0)] }

        let gold = (copper / 100).rounded(.down)
        let silver = ((copper - gold * 100) / 10).rounded(.down)
        let coins: [(coin: String, amount: Double)] = [
            ("gp", gold),
            ("sp", silver),
            ("cp", copper - gold * 100 - silver * 10),
        ]
        return coins.filter { $0.amount > 0 }
    }
}
