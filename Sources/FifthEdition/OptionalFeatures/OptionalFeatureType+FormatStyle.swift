//
//  OptionalFeatureType+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension OptionalFeatureType {
    /// Converts between ``OptionalFeatureType`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// OptionalFeatureType.battleMasterManeuver
    ///     .formatted(.optionalFeatureType)
    /// // "Maneuver, Battle Master"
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

public extension OptionalFeatureType.FormatStyle {
    /// Converts between ``OptionalFeatureType`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: OptionalFeatureType.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: OptionalFeatureType) -> AttributedString {
            // Capitalization of English game term not localized.
            var attributed = AttributedString(value.rawValue)
            attributed.optionalFeatureType = value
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
    func format(_ value: OptionalFeatureType) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == OptionalFeatureType.FormatStyle {
    /// Returns a format style to format the type of an optional feature.
    static var optionalFeatureType: Self {
        Self()
    }
}

public extension OptionalFeatureType {
    /// Converts between collections of ``OptionalFeatureType`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// let types: Set<OptionalFeatureType> = [.fighterFightingStyle, .paladinFightingStyle]
    /// types.formatted(.optionalFeatureTypes())
    /// // "Fighting Style; Fighter/Paladin"
    /// ```
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle,
        Sendable where Base.Element == OptionalFeatureType
    {
        /// Format style to use for values.
        public private(set) var memberStyle: OptionalFeatureType.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: OptionalFeatureType.FormatStyle, locale: Locale = .autoupdatingCurrent) {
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

public extension OptionalFeatureType.ListFormatStyle {
    /// Converts between collections of ``OptionalFeatureType`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: OptionalFeatureType.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            // Types of one family, such as the fighting styles of several classes, share its name: the part before the
            // last
            // punctuation.
            let types = value.sorted()
            let parts = types.map { $0.rawValue.split(separator: /[,;] /, maxSplits: 1) }
            let family = parts.first?.first
            let isFamily = parts.count > 1 && parts.allSatisfy { $0.count == 2 && $0.first == family }

            return types.enumerated().reduce(into: AttributedString()) { attributed, type in
                if type.offset > 0 {
                    attributed.append(AttributedString("/"))
                }

                var member = style.memberStyle.locale(style.locale).attributed.format(type.element)
                if isFamily, type.offset > 0, let range = member.range(of: String(parts[type.offset][1])) {
                    member = AttributedString(member[range])
                }
                attributed.append(member)
            }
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
    /// Returns a format style to format the types of an optional feature.
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func optionalFeatureTypes<Base>(memberStyle: OptionalFeatureType.FormatStyle) -> Self
        where Self == OptionalFeatureType.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format the types of an optional feature.
    /// - Returns: Format style.
    static func optionalFeatureTypes<Base>() -> Self where Self == OptionalFeatureType.ListFormatStyle<Base> {
        Self(memberStyle: OptionalFeatureType.FormatStyle())
    }
}
