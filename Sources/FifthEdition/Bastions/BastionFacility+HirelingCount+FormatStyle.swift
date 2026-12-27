//
//  BastionFacility+HirelingCount+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

public extension BastionFacility.HirelingCount {
    /// Converts between ``BastionFacility/HirelingCount`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// BastionFacility.HirelingCount(.exact(2), space: .vast)
    ///     .formatted(.bastionFacilityHirelingCount)
    /// // "2 (Vast)"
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

public extension BastionFacility.HirelingCount.FormatStyle {
    /// Converts between ``BastionFacility/HirelingCount`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: BastionFacility.HirelingCount.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: BastionFacility.HirelingCount) -> AttributedString {
            let space = value.space?.formatted(.bastionFacilitySpace().attributed.locale(style.locale))

            var attributed = switch (value.number, space) {
            case let (.atLeast, space?):
                // 2+ (Vast; see below)
                AttributedString(
                    localized: "\(style.number(for: value)) (\(space); see below)",
                    bundle: .module,
                    locale: style.locale,
                )
            case (.atLeast, nil):
                // 2+ (see below)
                AttributedString(
                    localized: "\(style.number(for: value)) (see below)",
                    bundle: .module,
                    locale: style.locale,
                )
            case let (_, space?):
                // 1 (Roomy)
                AttributedString(
                    localized: "\(style.number(for: value)) (\(space))",
                    bundle: .module,
                    locale: style.locale,
                )
            case (_, nil):
                // 1
                AttributedString(style.number(for: value))
            }

            attributed.bastionFacilityHirelingCount = value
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
    func format(_ value: BastionFacility.HirelingCount) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == BastionFacility.HirelingCount.FormatStyle {
    /// Returns a format style to format how many hirelings work in a facility.
    static var bastionFacilityHirelingCount: Self {
        Self()
    }
}

public extension BastionFacility.HirelingCount {
    /// Converts between collections of ``BastionFacility/HirelingCount`` values and their textual representations.
    ///
    /// The counts are listed in order of the size of the facility.
    ///
    /// For example:
    /// ```swift
    /// ([.init(.exact(2), space: .vast), .init(.exact(1), space: .roomy)] as Set<BastionFacility.HirelingCount>)
    ///     .formatted(.bastionFacilityHirelingCounts())
    /// // "1 (Roomy) or 2 (Vast)"
    /// ```
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle,
        Sendable where Base.Element == BastionFacility.HirelingCount
    {
        /// Format style to use for values.
        public private(set) var memberStyle: BastionFacility.HirelingCount.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: BastionFacility.HirelingCount.FormatStyle, locale: Locale = .autoupdatingCurrent) {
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

public extension BastionFacility.HirelingCount.ListFormatStyle {
    /// Converts between collections of ``BastionFacility/HirelingCount`` values and their attributed textual
    /// representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: BastionFacility.HirelingCount.ListFormatStyle<Base>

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
    /// Returns a format style to format collections of counts of the hirelings in a facility.
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func bastionFacilityHirelingCounts<Base>(memberStyle: BastionFacility.HirelingCount.FormatStyle) -> Self
        where Self == BastionFacility.HirelingCount.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format collections of counts of the hirelings in a facility.
    /// - Returns: Format style.
    static func bastionFacilityHirelingCounts<Base>() -> Self
        where Self == BastionFacility.HirelingCount.ListFormatStyle<Base>
    {
        Self(memberStyle: BastionFacility.HirelingCount.FormatStyle())
    }
}

private extension BastionFacility.HirelingCount.FormatStyle {
    /// Returns the text of the number of hirelings.
    /// - Parameter value: Count to format the number of.
    /// - Returns: Formatted number, such as "1", "1–3", or "2+".
    func number(for value: BastionFacility.HirelingCount) -> String {
        let format: IntegerFormatStyle<Int> = .number.locale(locale)
        return switch value.number {
        case let .atLeast(number):
            String(localized: "\(number.formatted(format))+", bundle: .module, locale: locale)
        case let .exact(number):
            number.formatted(format)
        case let .range(range):
            String(
                localized: "\(range.lowerBound.formatted(format))–\(range.upperBound.formatted(format))",
                bundle: .module,
                locale: locale,
            )
        }
    }
}
