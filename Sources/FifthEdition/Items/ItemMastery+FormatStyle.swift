//
//  ItemMastery+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension ItemMastery {
    /// Converts between collections of ``ItemMastery`` values with their sources and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// [Sourced(ItemMastery.sap, source: "XPHB")]
    ///     .formatted(.itemMasteries())
    /// // "Sap"
    /// ```
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle,
        Sendable where Base.Element == Sourced<ItemMastery>
    {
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
}

public extension ItemMastery.ListFormatStyle {
    /// Converts between collections of ``ItemMastery`` values with their sources and their attributed textual
    /// representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: ItemMastery.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            let masteries = value.sorted().map { mastery in
                // The names are always capitalized.
                var attributed = AttributedString(mastery.value.rawValue)
                attributed.reference = .content(.itemMastery, name: mastery.value.rawValue, source: mastery.source)
                attributed.itemMastery = mastery.value
                guard let note = mastery.note else { return attributed }
                return attributed + AttributedString(" ") + AttributedString(note).formatted(.group(type: .parens))
            }
            let separator = AttributedString(localized: ", ", bundle: .module, locale: style.locale)
            return masteries.dropFirst().reduce(masteries.first ?? AttributedString()) { $0 + separator + $1 }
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
    /// Returns a format style to format the mastery properties of a weapon.
    /// - Returns: Format style.
    static func itemMasteries<Base>() -> Self where Self == ItemMastery.ListFormatStyle<Base> {
        Self()
    }
}
