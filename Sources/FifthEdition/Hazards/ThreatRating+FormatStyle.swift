//
//  ThreatRating+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension ThreatRating {
    /// Converts between ``ThreatRating`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// ThreatRating(.deadly, levels: 5...10)
    ///     .formatted(.threatRating(danger: "Trap"))
    /// // "Deadly Trap (Levels 5–10)"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// ThreatRating(.deadly, levels: 5...10)
        ///     .formatted(.threatRating(case: .capitalized))
        /// // "Deadly (Levels 5–10)"
        ///
        /// ThreatRating(.deadly, levels: 5...10)
        ///     .formatted(.threatRating(case: .lowercased))
        /// // "deadly (level 5–10)"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word, as in 2024 books.
            case capitalized

            /// Use lowercase, as in 2014 books.
            case lowercased
        }

        /// Where to put how serious the threat is.
        ///
        /// For example:
        /// ```swift
        /// ThreatRating(.deadly, levels: 5...10)
        ///     .formatted(.threatRating(danger: "Trap", threat: .leading))
        /// // "Deadly Trap (Levels 5–10)"
        ///
        /// ThreatRating(.deadly, levels: 5...10)
        ///     .formatted(.threatRating(case: .lowercased, danger: "Simple trap", threat: .trailing))
        /// // "Simple trap (level 5–10, deadly threat)"
        /// ```
        public enum ThreatPosition: String, CaseIterable, Codable, Sendable {
            /// Put the threat before the kind of danger, as in 2024 books.
            case leading

            /// Put the threat after the levels, as in 2014 books.
            case trailing
        }

        /// How to capitalize the formatted value.
        public var `case`: Case

        /// Kind of danger that is rated, as text that is already formatted.
        public var danger: String?

        /// Where to put how serious the threat is.
        public var threat: ThreatPosition

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the formatted value.
        ///   - danger: Kind of danger that is rated, as text that is already formatted.
        ///   - threat: Where to put how serious the threat is.
        ///   - locale: The locale of the format style.
        public init(
            case: Case = .capitalized,
            danger: String? = nil,
            threat: ThreatPosition = .leading,
            locale: Locale = .autoupdatingCurrent,
        ) {
            self.case = `case`
            self.danger = danger
            self.threat = threat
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

public extension ThreatRating.FormatStyle {
    /// Converts between ``ThreatRating`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: ThreatRating.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: ThreatRating) -> AttributedString {
            // Capitalization of English game term not localized.
            let threat = switch style.case {
            case .capitalized: value.threat.rawValue.capitalized
            case .lowercased: value.threat.rawValue
            }

            var attributed = switch style.threat {
            case .leading:
                // Deadly Trap (Levels 5–10)
                switch (style.danger, style.levels(of: value)) {
                case let (danger?, levels?): style.localized("\(threat) \(danger) (\(levels))")
                case let (danger?, nil): style.localized("\(threat) \(danger)")
                case let (nil, levels?): style.localized("\(threat) (\(levels))")
                case (nil, nil): AttributedString(threat)
                }
            case .trailing:
                // Simple trap (level 5–10, deadly threat)
                switch (style.danger, style.levels(of: value), style.case) {
                case let (danger?, levels?, .capitalized): style.localized("\(danger) (\(levels), \(threat) Threat)")
                case let (danger?, levels?, .lowercased): style.localized("\(danger) (\(levels), \(threat) threat)")
                case let (danger?, nil, .capitalized): style.localized("\(danger) (\(threat) Threat)")
                case let (danger?, nil, .lowercased): style.localized("\(danger) (\(threat) threat)")
                case let (nil, levels?, .capitalized): style.localized("\(levels), \(threat) Threat")
                case let (nil, levels?, .lowercased): style.localized("\(levels), \(threat) threat")
                case (nil, nil, .capitalized): style.localized("\(threat) Threat")
                case (nil, nil, .lowercased): style.localized("\(threat) threat")
                }
            }

            attributed.threatRating = value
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
    func format(_ value: ThreatRating) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == ThreatRating.FormatStyle {
    /// Returns a format style to format how dangerous a trap or hazard is.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    ///   - danger: Kind of danger that is rated, as text that is already formatted.
    ///   - threat: Where to put how serious the threat is.
    /// - Returns: Format style.
    static func threatRating(
        case: Self.Case = .capitalized,
        danger: String? = nil,
        threat: Self.ThreatPosition = .leading,
    ) -> Self {
        Self(case: `case`, danger: danger, threat: threat)
    }
}

private extension ThreatRating.FormatStyle {
    /// Formats the levels that a rating is for.
    /// - Parameter value: Rating to format.
    /// - Returns: The formatted levels, or `nil` when it is for every level.
    func levels(of value: ThreatRating) -> String? {
        guard let levels = value.levels else { return nil }

        let min = levels.lowerBound.formatted(.number.locale(locale))
        let max = levels.upperBound.formatted(.number.locale(locale))
        return switch (`case`, levels.count == 1) {
        case (.capitalized, true): String(localized: "Level \(min)", bundle: .module, locale: locale)
        case (.lowercased, true): String(localized: "level \(min)", bundle: .module, locale: locale)
        case (.capitalized, false): String(localized: "Levels \(min)–\(max)", bundle: .module, locale: locale)
        case (.lowercased, false): String(localized: "level \(min)–\(max)", bundle: .module, locale: locale)
        }
    }

    /// Localizes a string in the locale of the format style.
    /// - Parameter key: String to localize.
    /// - Returns: The localized string.
    func localized(_ key: String.LocalizationValue) -> AttributedString {
        AttributedString(localized: key, bundle: .module, locale: locale)
    }
}

public extension ThreatRating {
    /// Converts between collections of ``ThreatRating`` values and their textual representations.
    ///
    /// The ratings are listed in order of level.
    ///
    /// For example:
    /// ```swift
    /// [ThreatRating(.deadly, levels: 1...4), ThreatRating(.nuisance, levels: 5...10)]
    ///     .formatted(.threatRatings(memberStyle: .threatRating(danger: "Trap")))
    /// // "Deadly Trap (Levels 1–4) or Nuisance Trap (Levels 5–10)"
    /// ```
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle, Sendable where Base.Element == ThreatRating {
        /// Format style to use for values.
        public private(set) var memberStyle: ThreatRating.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: ThreatRating.FormatStyle, locale: Locale = .autoupdatingCurrent) {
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

public extension ThreatRating.ListFormatStyle {
    /// Converts between collections of ``ThreatRating`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: ThreatRating.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            value.sorted()
                .map { rating in
                    rating.formatted(style.memberStyle.locale(style.locale).attributed)
                }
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
    /// Returns a format style to format collections of threat ratings.
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func threatRatings<Base>(memberStyle: ThreatRating.FormatStyle) -> Self
        where Self == ThreatRating.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format collections of threat ratings.
    /// - Returns: Format style.
    static func threatRatings<Base>() -> Self where Self == ThreatRating.ListFormatStyle<Base> {
        Self(memberStyle: ThreatRating.FormatStyle())
    }
}
