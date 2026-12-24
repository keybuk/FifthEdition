//
//  Speed+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/12/26.
//

import Foundation

public extension Speed {
    /// Converts between ``Speed`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to write the unit.
        public enum Unit: String, CaseIterable, Codable, Sendable {
            /// Abbreviate the unit, as in stat blocks.
            case abbreviated

            /// Write the unit in full, as in the traits of a species.
            case full
        }

        /// How to write the unit.
        public var unit: Unit

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - unit: How to write the unit.
        ///   - locale: The locale of the format style.
        public init(unit: Unit = .abbreviated, locale: Locale = .autoupdatingCurrent) {
            self.unit = unit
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

public extension Speed.FormatStyle {
    /// Converts between ``Speed`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Speed.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Speed) -> AttributedString {
            var attributed: AttributedString
            switch value {
            case let .speed(speed, condition):
                attributed = switch style.unit {
                case .abbreviated:
                    AttributedString(
                        localized: "\(speed, format: .number.attributed) ft.",
                        bundle: .module,
                        locale: style.locale,
                    )
                case .full:
                    AttributedString(
                        localized: "\(speed, format: .number.attributed) feet",
                        bundle: .module,
                        locale: style.locale,
                    )
                }

                if let condition {
                    attributed += " "
                    attributed += MarkupFormatStyle(locale: style.locale).attributed.format(condition)
                }
            case .walkingSpeed:
                attributed = AttributedString(
                    localized: "equal to your walking speed",
                    bundle: .module,
                    locale: style.locale,
                )
            }

            attributed.speed = value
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
    func format(_ value: Speed) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Speed.FormatStyle {
    /// Returns a format style to format a speed.
    static var speed: Self {
        Self()
    }

    /// Returns a format style to format a speed.
    ///
    /// - Parameter unit: How to write the unit.
    /// - Returns: Format style.
    static func speed(unit: Speed.FormatStyle.Unit) -> Self {
        Self(unit: unit)
    }
}
