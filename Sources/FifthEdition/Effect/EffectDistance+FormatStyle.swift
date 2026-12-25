//
//  EffectDistance+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation

public extension EffectDistance {
    /// Converts between ``EffectDistance`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to mark the plural of the unit.
        ///
        /// For example:
        /// ```swift
        /// EffectDistance.feet(15)
        ///     .formatted(.effectDistance(plural: .internal))
        /// // "15 feet"
        ///
        /// EffectDistance.feet(15)
        ///     .formatted(.effectDistance(plural: .unmarked))
        /// // "15-foot"
        /// ```
        public enum Plural: String, CaseIterable, Codable, Sendable {
            /// Unit in the plural, for a distance on its own, as in "15 feet".
            case `internal`

            /// Unit without a plural, joined to the number to modify the noun that follows, as in "15-foot cone".
            case unmarked
        }

        /// How to mark the plural of the unit.
        public var plural: Plural

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - plural: How to mark the plural of the unit.
        ///   - locale: The locale of the format style.
        public init(plural: Plural = .internal, locale: Locale = .autoupdatingCurrent) {
            self.plural = plural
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

public extension EffectDistance.FormatStyle {
    /// Converts between ``EffectDistance`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: EffectDistance.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: EffectDistance) -> AttributedString {
            var attributed = switch (value, style.plural) {
            case let (.feet(number), .internal):
                AttributedString(
                    Measurement(value: Double(number), unit: UnitLength.feet)
                        .formatted(.measurement(width: .wide, usage: .asProvided).locale(style.locale)),
                )
            case let (.feet(number), .unmarked):
                AttributedString(
                    localized: "\(number.formatted(.number.locale(style.locale)))-foot",
                    bundle: .module,
                    locale: style.locale,
                )
            case let (.yards(number), .internal):
                AttributedString(
                    Measurement(value: Double(number), unit: UnitLength.yards)
                        .formatted(.measurement(width: .wide, usage: .asProvided).locale(style.locale)),
                )
            case let (.yards(number), .unmarked):
                AttributedString(
                    localized: "\(number.formatted(.number.locale(style.locale)))-yard",
                    bundle: .module,
                    locale: style.locale,
                )
            case let (.miles(number), .internal):
                AttributedString(
                    Measurement(value: Double(number), unit: UnitLength.miles)
                        .formatted(.measurement(width: .wide, usage: .asProvided).locale(style.locale)),
                )
            case let (.miles(number), .unmarked):
                AttributedString(
                    localized: "\(number.formatted(.number.locale(style.locale)))-mile",
                    bundle: .module,
                    locale: style.locale,
                )
            case let (.custom(number?, unit), .internal):
                AttributedString(
                    localized: "\(number.formatted(.number.locale(style.locale))) \(unit)",
                    bundle: .module,
                    locale: style.locale,
                )
            case let (.custom(number?, unit), .unmarked):
                AttributedString(
                    localized: "\(number.formatted(.number.locale(style.locale)))-\(unit)",
                    bundle: .module,
                    locale: style.locale,
                )
            case let (.custom(nil, unit), _):
                AttributedString(unit)
            case (.caster, _):
                AttributedString(localized: "Self", bundle: .module, locale: style.locale)
            case (.touch, _):
                AttributedString(localized: "Touch", bundle: .module, locale: style.locale)
            case (.sight, _):
                AttributedString(localized: "Sight", bundle: .module, locale: style.locale)
            case (.plane, _):
                AttributedString(localized: "Unlimited on the same plane", bundle: .module, locale: style.locale)
            case (.unlimited, _):
                AttributedString(localized: "Unlimited", bundle: .module, locale: style.locale)
            }

            attributed.effectDistance = value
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
    func format(_ value: EffectDistance) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == EffectDistance.FormatStyle {
    /// Returns a format style to format the distance of an effect.
    ///
    /// - Parameters:
    ///   - plural: How to mark the plural of the unit.
    /// - Returns: Format style.
    static func effectDistance(plural: Self.Plural = .internal) -> Self {
        Self(plural: plural)
    }
}
