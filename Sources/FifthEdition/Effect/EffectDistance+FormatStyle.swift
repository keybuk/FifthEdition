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
        /// How to inflect the formatted value.
        ///
        /// For example:
        /// ```swift
        /// EffectDistance.feet(15)
        ///     .formatted(.effectDistance(form: .normal))
        /// // "15 feet"
        ///
        /// EffectDistance.feet(15)
        ///     .formatted(.effectDistance(form: .modifier))
        /// // "15-foot"
        /// ```
        public enum Form: String, CaseIterable, Codable, Sendable {
            /// Distance on its own, as in "15 feet".
            case normal

            /// Distance that modifies the noun that follows it, as in "15-foot cone".
            case modifier
        }

        /// How to inflect the formatted value.
        public var form: Form

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - form: How to inflect the formatted value.
        ///   - locale: The locale of the format style.
        public init(form: Form = .normal, locale: Locale = .autoupdatingCurrent) {
            self.form = form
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
            var attributed = switch (value, style.form) {
            case let (.feet(number), .normal):
                AttributedString(
                    Measurement(value: Double(number), unit: UnitLength.feet)
                        .formatted(.measurement(width: .wide, usage: .asProvided).locale(style.locale)),
                )
            case let (.feet(number), .modifier):
                AttributedString(
                    localized: "\(number.formatted(.number.locale(style.locale)))-foot",
                    bundle: .module,
                    locale: style.locale,
                )
            case let (.yards(number), .normal):
                AttributedString(
                    Measurement(value: Double(number), unit: UnitLength.yards)
                        .formatted(.measurement(width: .wide, usage: .asProvided).locale(style.locale)),
                )
            case let (.yards(number), .modifier):
                AttributedString(
                    localized: "\(number.formatted(.number.locale(style.locale)))-yard",
                    bundle: .module,
                    locale: style.locale,
                )
            case let (.miles(number), .normal):
                AttributedString(
                    Measurement(value: Double(number), unit: UnitLength.miles)
                        .formatted(.measurement(width: .wide, usage: .asProvided).locale(style.locale)),
                )
            case let (.miles(number), .modifier):
                AttributedString(
                    localized: "\(number.formatted(.number.locale(style.locale)))-mile",
                    bundle: .module,
                    locale: style.locale,
                )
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
    ///   - form: How to inflect the formatted value.
    /// - Returns: Format style.
    static func effectDistance(form: Self.Form = .normal) -> Self {
        Self(form: form)
    }
}
