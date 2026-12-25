//
//  EffectDuration+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation

public extension EffectDuration {
    /// Converts between ``EffectDuration`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// EffectDuration(.timed(1...1, .hour))
    ///     .formatted(.effectDuration)
    /// // "1 hour"
    ///
    /// EffectDuration(.timed(10...10, .minute), isConcentration: true)
    ///     .formatted(.effectDuration)
    /// // "Concentration, up to 10 minutes"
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

public extension EffectDuration.FormatStyle {
    /// Converts between ``EffectDuration`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: EffectDuration.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: EffectDuration) -> AttributedString {
            var attributed: AttributedString
            switch value.length {
            case .instant:
                attributed = AttributedString(localized: "Instantaneous", bundle: .module, locale: style.locale)
            case let .timed(range, unit):
                // A lower bound beneath the upper bound means "up to" the upper bound.
                let number = range.upperBound

                // Units that Foundation has no format for are inflected to agree with the number.
                let length = switch unit {
                case .turn:
                    AttributedString(
                        localized: "^[\(number) turn](inflect: true)",
                        bundle: .module,
                        locale: style.locale,
                    )
                case .round:
                    AttributedString(
                        localized: "^[\(number) round](inflect: true)",
                        bundle: .module,
                        locale: style.locale,
                    )
                case .minute:
                    AttributedString(
                        Duration.seconds(number * 60)
                            .formatted(.units(allowed: [.minutes], width: .wide).locale(style.locale)),
                    )
                case .hour:
                    AttributedString(
                        Duration.seconds(number * 3600)
                            .formatted(.units(allowed: [.hours], width: .wide).locale(style.locale)),
                    )
                case .day:
                    AttributedString(
                        Duration.seconds(number * 86400)
                            .formatted(.units(allowed: [.days], width: .wide).locale(style.locale)),
                    )
                case .week:
                    AttributedString(
                        Duration.seconds(number * 604_800)
                            .formatted(.units(allowed: [.weeks], width: .wide).locale(style.locale)),
                    )
                case .month:
                    AttributedString(
                        localized: "^[\(number) month](inflect: true)",
                        bundle: .module,
                        locale: style.locale,
                    )
                case .year:
                    AttributedString(
                        localized: "^[\(number) year](inflect: true)",
                        bundle: .module,
                        locale: style.locale,
                    )
                case _ where number > 1:
                    AttributedString(
                        localized: "^[\(number) \(unit.rawValue)](inflect: true)",
                        bundle: .module,
                        locale: style.locale,
                    )
                default:
                    AttributedString(
                        localized: "\(number.formatted(.number.locale(style.locale))) \(unit.rawValue)",
                        bundle: .module,
                        locale: style.locale,
                    )
                }

                attributed = if value.isConcentration {
                    AttributedString(localized: "Concentration, up to \(length)", bundle: .module, locale: style.locale)
                } else if range.lowerBound < range.upperBound {
                    AttributedString(localized: "Up to \(length)", bundle: .module, locale: style.locale)
                } else {
                    length
                }
            case let .until(until):
                let ends = until.sorted()
                    .map { end in
                        switch end {
                        case .dispelled: AttributedString(localized: "dispelled", bundle: .module, locale: style.locale)
                        case .triggered: AttributedString(localized: "triggered", bundle: .module, locale: style.locale)
                        case .discharged: AttributedString(
                                localized: "discharged",
                                bundle: .module,
                                locale: style.locale,
                            )
                        default: AttributedString(end.rawValue)
                        }
                    }
                    .formatted(.list(type: .or).locale(style.locale))

                attributed = AttributedString(localized: "Until \(ends)", bundle: .module, locale: style.locale)
            case .permanent:
                attributed = AttributedString(localized: "Permanent", bundle: .module, locale: style.locale)
            case .special where value.isConcentration:
                attributed = AttributedString(localized: "Concentration", bundle: .module, locale: style.locale)
            case .special:
                attributed = AttributedString(localized: "Special", bundle: .module, locale: style.locale)
            }

            if let condition = value.condition {
                let attributedCondition = condition.formatted(.markup.attributed.locale(style.locale))
                attributed = AttributedString(
                    localized: "\(attributed) (\(attributedCondition))",
                    bundle: .module,
                    locale: style.locale,
                )
            }

            attributed.effectDuration = value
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
    func format(_ value: EffectDuration) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == EffectDuration.FormatStyle {
    /// Format style to format the duration of an effect.
    static var effectDuration: Self {
        Self()
    }
}

public extension EffectDuration {
    /// Converts between collections of ``EffectDuration`` values and their textual representations.
    ///
    /// The durations are listed in order. An effect with more than one duration is followed by "(see below)",
    /// since its description explains which applies.
    ///
    /// For example:
    /// ```swift
    /// let durations: Set<EffectDuration> = [EffectDuration(.instant), EffectDuration(.timed(1...1, .hour))]
    ///
    /// durations
    ///     .formatted(.effectDurations())
    /// // "Instantaneous or 1 hour (see below)"
    /// ```
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle, Sendable
        where Base.Element == EffectDuration
    {
        /// Format style to use for values.
        public private(set) var memberStyle: EffectDuration.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: EffectDuration.FormatStyle = EffectDuration.FormatStyle(),
                    locale: Locale = .autoupdatingCurrent)
        {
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

public extension EffectDuration.ListFormatStyle {
    /// Converts between collections of ``EffectDuration`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: EffectDuration.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            let list = value
                .sorted()
                .map { duration in
                    duration.formatted(style.memberStyle.locale(style.locale).attributed)
                }
                .formatted(.list(type: .or).locale(style.locale))

            return if value.count > 1 {
                AttributedString(localized: "\(list) (see below)", bundle: .module, locale: style.locale)
            } else {
                list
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
    /// Returns a format style to format collections of effect durations.
    ///
    /// - Returns: Format style.
    static func effectDurations<Base>() -> Self where Self == EffectDuration.ListFormatStyle<Base> {
        Self()
    }
}
