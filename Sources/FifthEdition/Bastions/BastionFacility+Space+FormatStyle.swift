//
//  BastionFacility+Space+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

public extension BastionFacility.Space {
    /// Converts between ``BastionFacility/Space`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// BastionFacility.Space.roomy
    ///     .formatted(.bastionFacilitySpace())
    /// // "Roomy"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// Whether to say how large the space is, and what it takes to add a basic facility of that size.
        ///
        /// For example:
        /// ```swift
        /// BastionFacility.Space.roomy
        ///     .formatted(.bastionFacilitySpace(details: .hidden))
        /// // "Roomy"
        ///
        /// BastionFacility.Space.roomy
        ///     .formatted(.bastionFacilitySpace(details: .shown))
        /// // "Roomy (16 squares, 1,000 GP, 45 days)"
        /// ```
        public enum Details: String, CaseIterable, Codable, Sendable {
            /// Leave them out, as for a special facility, whose space costs nothing.
            case hidden

            /// Follow the name with the details, as for a basic facility.
            case shown
        }

        /// Whether to say how large the space is, and what it takes to add a basic facility of that size.
        public var details: Details

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - details: Whether to say how large the space is, and what it takes to add a basic facility of that size.
        ///   - locale: The locale of the format style.
        public init(details: Details = .hidden, locale: Locale = .autoupdatingCurrent) {
            self.details = details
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

public extension BastionFacility.Space.FormatStyle {
    /// Converts between ``BastionFacility/Space`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: BastionFacility.Space.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: BastionFacility.Space) -> AttributedString {
            var attributed = if BastionFacility.Space(option: value.rawValue) != nil {
                // Capitalization of English game term not localized.
                AttributedString(value.rawValue.capitalized)
            } else {
                // Spaces used by homebrew are printed as they are written.
                AttributedString(value.rawValue)
            }

            if style.details == .shown, let squares = value.squares, let cost = value.basicCost,
               let days = value.basicDays
            {
                let number: IntegerFormatStyle<Int> = .number.locale(style.locale)
                let squares = squares.formatted(number)
                let cost = cost.formatted(.cost().attributed.locale(style.locale))
                let days = days.formatted(number)
                attributed = AttributedString(
                    localized: "\(attributed) (\(squares) squares, \(cost), \(days) days)",
                    bundle: .module,
                    locale: style.locale,
                )
            }

            attributed.bastionFacilitySpace = value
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
    func format(_ value: BastionFacility.Space) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == BastionFacility.Space.FormatStyle {
    /// Returns a format style to format the space that a facility takes up.
    ///
    /// - Parameter details: Whether to say how large the space is, and what it takes to add a basic facility of that
    ///   size.
    /// - Returns: Format style.
    static func bastionFacilitySpace(details: Self.Details = .hidden) -> Self {
        Self(details: details)
    }
}

public extension BastionFacility.Space {
    /// Converts between collections of ``BastionFacility/Space`` values and their textual representations.
    ///
    /// The spaces are listed in order of size.
    ///
    /// For example:
    /// ```swift
    /// ([.vast, .roomy] as Set<BastionFacility.Space>)
    ///     .formatted(.bastionFacilitySpaces())
    /// // "Roomy or Vast"
    /// ```
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle,
        Sendable where Base.Element == BastionFacility.Space
    {
        /// Format style to use for values.
        public private(set) var memberStyle: BastionFacility.Space.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: BastionFacility.Space.FormatStyle, locale: Locale = .autoupdatingCurrent) {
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

public extension BastionFacility.Space.ListFormatStyle {
    /// Converts between collections of ``BastionFacility/Space`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: BastionFacility.Space.ListFormatStyle<Base>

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
    /// Returns a format style to format collections of spaces that a facility takes up.
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func bastionFacilitySpaces<Base>(memberStyle: BastionFacility.Space.FormatStyle) -> Self
        where Self == BastionFacility.Space.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format collections of spaces that a facility takes up.
    /// - Returns: Format style.
    static func bastionFacilitySpaces<Base>() -> Self where Self == BastionFacility.Space.ListFormatStyle<Base> {
        Self(memberStyle: BastionFacility.Space.FormatStyle())
    }
}
