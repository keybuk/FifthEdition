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

        /// Format style to use for the size of the area.
        public private(set) var distanceStyle: EffectDistance.FormatStyle

        /// Format style to use for the shape of the area.
        public private(set) var shapeStyle: EffectShape.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - area: Whether the area of an effect that originates from its caster follows the range.
        ///   - distanceStyle: Format style to use for the size of the area.
        ///   - shapeStyle: Format style to use for the shape of the area.
        ///   - locale: The locale of the format style.
        public init(area: Area = .hidden,
                    distanceStyle: EffectDistance.FormatStyle = EffectDistance.FormatStyle(plural: .unmarked),
                    shapeStyle: EffectShape.FormatStyle = EffectShape.FormatStyle(case: .lowercased),
                    locale: Locale = .autoupdatingCurrent)
        {
            self.area = area
            self.distanceStyle = distanceStyle
            self.shapeStyle = shapeStyle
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
                let size = distance.formatted(style.distanceStyle.attributed.locale(style.locale))
                let shapeStyle = style.shapeStyle.attributed.locale(style.locale)
                let area = switch shape {
                case .cylinder, .hemisphere, .sphere:
                    AttributedString(
                        localized: "\(size)-radius \(shape, format: shapeStyle)",
                        bundle: .module,
                        locale: style.locale,
                    )
                default:
                    AttributedString(
                        localized: "\(size) \(shape, format: shapeStyle)",
                        bundle: .module,
                        locale: style.locale,
                    )
                }

                attributed = AttributedString(localized: "Self (\(area))", bundle: .module, locale: style.locale)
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
    ///   - distanceStyle: Format style to use for the size of the area.
    ///   - shapeStyle: Format style to use for the shape of the area.
    /// - Returns: Format style.
    static func effectRange(area: Self.Area = .hidden,
                            distanceStyle: EffectDistance.FormatStyle = EffectDistance.FormatStyle(plural: .unmarked),
                            shapeStyle: EffectShape.FormatStyle = EffectShape.FormatStyle(case: .lowercased)) -> Self
    {
        Self(area: area, distanceStyle: distanceStyle, shapeStyle: shapeStyle)
    }
}
