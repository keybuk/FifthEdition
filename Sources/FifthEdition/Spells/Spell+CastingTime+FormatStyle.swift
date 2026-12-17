//
//  Spell+CastingTime+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import Foundation

public extension Spell {
    /// Converts between ``Spell`` values and the textual representations of their casting times.
    ///
    /// The casting times are listed in order.
    struct CastingTimeFormatStyle: Foundation.FormatStyle, Sendable {
        /// Whether a spell that can be cast as a ritual lists that after its casting times.
        ///
        /// For example:
        /// ```swift
        /// let alarm = Spell(
        ///     name: "Alarm",
        ///     source: "XPHB",
        ///     level: 1,
        ///     school: .abjuration,
        ///     canBeRitual: true,
        ///     castingTime: [ActivationTime(.minute, number: 1)],
        ///     range: EffectRange(.point, distance: .feet(30)),
        ///     duration: [EffectDuration(.timed(8...8, .hour))],
        ///     entries: [],
        /// )
        ///
        /// alarm
        ///     .formatted(.castingTime(ritual: .shown))
        /// // "1 minute or Ritual"
        ///
        /// alarm
        ///     .formatted(.castingTime(ritual: .hidden))
        /// // "1 minute"
        /// ```
        public enum Ritual: String, CaseIterable, Codable, Sendable {
            /// List the ritual after the casting times, as in 2024 stat blocks.
            case shown

            /// Leave the ritual out, as in 2014 stat blocks, which tag the level and school of the spell.
            case hidden
        }

        /// Format style to use for casting times.
        public private(set) var memberStyle: ActivationTime.FormatStyle

        /// Whether a spell that can be cast as a ritual lists that after its casting times.
        public var ritual: Ritual

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for casting times.
        ///   - ritual: Whether a spell that can be cast as a ritual lists that after its casting times.
        ///   - locale: The locale of the format style.
        public init(memberStyle: ActivationTime.FormatStyle = ActivationTime.FormatStyle(),
                    ritual: Ritual = .shown,
                    locale: Locale = .autoupdatingCurrent)
        {
            self.memberStyle = memberStyle
            self.ritual = ritual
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

public extension Spell.CastingTimeFormatStyle {
    /// Converts between ``Spell`` values and the attributed textual representations of their casting times.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Spell.CastingTimeFormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Spell) -> AttributedString {
            var times = value.castingTime
                .sorted()
                .map { time in
                    time.formatted(style.memberStyle.locale(style.locale).attributed)
                }

            if value.canBeRitual, style.ritual == .shown {
                switch style.memberStyle.case {
                case .capitalized:
                    times.append(AttributedString(localized: "Ritual", bundle: .module, locale: style.locale))
                case .lowercased:
                    times.append(AttributedString(localized: "ritual", bundle: .module, locale: style.locale))
                }
            }

            return times.formatted(.list(type: .or).locale(style.locale))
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
    func format(_ value: Spell) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Spell.CastingTimeFormatStyle {
    /// Returns a format style to format the casting times of a spell.
    ///
    /// - Parameters:
    ///   - memberStyle: Format style to use for casting times.
    ///   - ritual: Whether a spell that can be cast as a ritual lists that after its casting times.
    /// - Returns: Format style.
    static func castingTime(memberStyle: ActivationTime.FormatStyle = ActivationTime.FormatStyle(),
                            ritual: Self.Ritual = .shown) -> Self
    {
        Self(memberStyle: memberStyle, ritual: ritual)
    }
}
