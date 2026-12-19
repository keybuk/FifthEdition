//
//  EffectRange+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation

public extension EffectRange {
    /// Converts between ``EffectRange`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// Whether the area of an effect that originates from its caster follows the range.
        ///
        /// For example:
        /// ```swift
        /// EffectRange(.cone, distance: .feet(15))
        ///     .formatted(.effectRange(area: .hidden))
        /// // "Self"
        ///
        /// EffectRange(.cone, distance: .feet(15))
        ///     .formatted(.effectRange(area: .shown))
        /// // "Self (15-foot cone)"
        /// ```
        public enum Area: String, CaseIterable, Codable, Sendable {
            /// Leave the area out, as in 2024 stat blocks.
            case hidden

            /// Follow the range with the area, as in 2014 stat blocks.
            case shown
        }

        /// Whether the area of an effect that originates from its caster follows the range.
        public var area: Area

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - area: Whether the area of an effect that originates from its caster follows the range.
        ///   - locale: The locale of the format style.
        public init(area: Area = .hidden, locale: Locale = .autoupdatingCurrent) {
            self.area = area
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

public extension EffectRange.FormatStyle {
    /// Converts between ``EffectRange`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: EffectRange.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: EffectRange) -> AttributedString {
            var attributed: AttributedString
            switch (value.shape, value.distance) {
            case (.special, _), (.point, nil):
                attributed = AttributedString(localized: "Special", bundle: .module, locale: style.locale)
            case let (.point, distance?):
                attributed = distance.formatted(EffectDistance.FormatStyle().attributed.locale(style.locale))
            case let (shape, distance?) where style.area == .shown:
                let size = distance.formatted(
                    EffectDistance.FormatStyle(form: .modifier).attributed.locale(style.locale),
                )
                let shaped = switch shape {
                case .cone: AttributedString(localized: "\(size) cone", bundle: .module, locale: style.locale)
                case .cube: AttributedString(localized: "\(size) cube", bundle: .module, locale: style.locale)
                case .cylinder:
                    AttributedString(localized: "\(size)-radius cylinder", bundle: .module, locale: style.locale)
                case .emanation:
                    AttributedString(localized: "\(size) emanation", bundle: .module, locale: style.locale)
                case .hemisphere:
                    AttributedString(localized: "\(size)-radius hemisphere", bundle: .module, locale: style.locale)
                case .line: AttributedString(localized: "\(size) line", bundle: .module, locale: style.locale)
                case .radius, .sphere:
                    AttributedString(localized: "\(size) radius", bundle: .module, locale: style.locale)
                case .point, .special: size
                }

                attributed = AttributedString(localized: "Self (\(shaped))", bundle: .module, locale: style.locale)
            default:
                attributed = AttributedString(localized: "Self", bundle: .module, locale: style.locale)
            }

            attributed.effectRange = value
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
    func format(_ value: EffectRange) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == EffectRange.FormatStyle {
    /// Returns a format style to format the range of an effect.
    ///
    /// - Parameters:
    ///   - area: Whether the area of an effect that originates from its caster follows the range.
    /// - Returns: Format style.
    static func effectRange(area: Self.Area = .hidden) -> Self {
        Self(area: area)
    }
}
