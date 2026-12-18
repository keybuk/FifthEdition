//
//  Creature+Speeds+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

import Foundation

public extension Creature.Speeds {
    /// Converts between ``Creature/Speeds`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to format the movement.
        public var movement: Movement.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - style: How to format the movement.
        ///   - locale: The locale of the format style.
        public init(style: Movement.FormatStyle, locale: Locale = .autoupdatingCurrent) {
            movement = style
            self.locale = locale
        }

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the formatted value.
        ///   - locale: The locale of the format style.
        public init(case: Movement.FormatStyle.Case = .capitalized,
                    locale: Locale = .autoupdatingCurrent)
        {
            movement = Movement.FormatStyle(case: `case`)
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

public extension Creature.Speeds.FormatStyle {
    /// Converts between ``Creature/Speeds`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Creature.Speeds.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Creature.Speeds) -> AttributedString {
            if value.varies {
                var attributed = switch style.movement.case {
                case .capitalized: AttributedString(localized: "Varies", bundle: .module, locale: style.locale)
                case .lowercased: AttributedString(localized: "varies", bundle: .module, locale: style.locale)
                }

                attributed.creature.speeds = value
                return attributed
            }

            // A creature without a walking speed has one of 0 ft. unless it is hidden.
            var speeds = value.speeds
            if speeds[.walk] == nil, !value.hidden.contains(.walk) {
                speeds[.walk] = [.speed(0)]
            }

            var attributedSpeeds = speeds
                .filter { !value.hidden.contains($0.key) }
                .sorted { $0.key < $1.key }
                .map { movement, speeds in
                    if movement == .walk {
                        speeds.formatted(.list(
                            memberStyle: .speed.attributed,
                            type: .and,
                            width: .narrow,
                        ).locale(style.locale))
                    } else {
                        AttributedString(
                            localized: "\(movement, format: style.movement.attributed) \(speeds, format: .list(memberStyle: .speed.attributed, type: .and, width: .narrow))",
                            bundle: .module,
                            locale: style.locale,
                        )
                    }
                }

            if !value.chooseMovement.isEmpty, let choiceSpeed = value.choiceSpeed {
                attributedSpeeds.append(AttributedString(
                    localized: "\(value.chooseMovement.sorted(), format: .list(memberStyle: style.movement.attributed, type: .or)) \(choiceSpeed, format: .speed.attributed)",
                    bundle: .module,
                    locale: style.locale,
                ))
            }

            var attributed = attributedSpeeds.formatted(.list(type: .and, width: .narrow).locale(style.locale))
            attributed.creature.speeds = value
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
    func format(_ value: Creature.Speeds) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Creature.Speeds.FormatStyle {
    /// Returns a format style to format speeds.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted movement.
    /// - Returns: Formatted value.
    static func speeds(case: Movement.FormatStyle.Case = .capitalized) -> Self {
        Self(style: Movement.FormatStyle(case: `case`))
    }
}
