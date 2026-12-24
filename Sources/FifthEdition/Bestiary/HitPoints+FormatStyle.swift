//
//  HitPoints+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/12/26.
//

import Foundation

public extension HitPoints {
    /// Converts between ``HitPoints`` values and their textual representations.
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

public extension HitPoints.FormatStyle {
    /// Converts between ``HitPoints`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: HitPoints.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: HitPoints) -> AttributedString {
            var attributed = switch value {
            case let .hp(notation, nil, _) where notation.isFixed:
                notation.average.formatted(.number.attributed.locale(style.locale))
            case let .hp(notation, given, _):
                // The hit points can be rolled in place of using the average, and have a roll of their own to say so.
                AttributedString(
                    localized: "\(given ?? notation.average, format: .number.attributed) (\(notation, format: .dice(roll: .hitPoints(notation, given: given)).attributed))",
                    bundle: .module,
                    locale: style.locale,
                )
            case let .other(average, formula, _):
                AttributedString(localized: "\(average, format: .number.attributed) (\(formula))",
                                 bundle: .module,
                                 locale: style.locale)
            case let .special(special, _):
                MarkupFormatStyle(locale: style.locale).attributed.format(special)
            }

            attributed.hitPoints = value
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
    func format(_ value: HitPoints) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == HitPoints.FormatStyle {
    /// Returns a format style to format hit points.
    static var hitPoints: Self {
        Self()
    }
}
