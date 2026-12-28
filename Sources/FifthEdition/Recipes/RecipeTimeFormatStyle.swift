//
//  RecipeTimeFormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

/// Converts between times in minutes, as recipes give them, and their textual representations.
///
/// For example:
/// ```swift
/// (90...90).formatted(.recipeTime)
/// // "1 hour, 30 minutes"
///
/// (10...15).formatted(.recipeTime)
/// // "10 to 15 minutes"
/// ```
public struct RecipeTimeFormatStyle: FormatStyle, Sendable {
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

public extension RecipeTimeFormatStyle {
    /// Converts between times in minutes and their attributed textual representations.
    struct Attributed: FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: RecipeTimeFormatStyle

        /// Formats a value, using this style.
        public func format(_ value: ClosedRange<Int>) -> AttributedString {
            let lower = value.lowerBound
            let upper = value.upperBound
            let length: Duration.UnitsFormatStyle = .units(allowed: [.days, .hours, .minutes], width: .wide)
                .locale(style.locale)
            let upperText = Duration.seconds(upper * 60).formatted(length)

            // Name the unit once when both ends are a whole number of the same one, such as "10 to 15 minutes".
            let units = [(minutes: 1440, limit: Int.max), (minutes: 60, limit: 1440), (minutes: 1, limit: 60)]
            let unit = units.first { lower % $0.minutes == 0 && upper % $0.minutes == 0 && upper < $0.limit }

            let lowerText = if let unit {
                (lower / unit.minutes).formatted(.number.locale(style.locale))
            } else {
                Duration.seconds(lower * 60).formatted(length)
            }

            var attributed = if lower == upper {
                AttributedString(upperText)
            } else {
                AttributedString(localized: "\(lowerText) to \(upperText)", bundle: .module, locale: style.locale)
            }
            attributed.recipeTime = value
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
    func format(_ value: ClosedRange<Int>) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == RecipeTimeFormatStyle {
    /// Returns a format style to format a time in minutes.
    static var recipeTime: Self {
        Self()
    }
}
