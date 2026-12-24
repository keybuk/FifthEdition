//
//  VehiclePace+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension VehiclePace {
    /// Converts between ``VehiclePace`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// VehiclePace(4)
    ///     .formatted(.vehiclePace())
    /// // "4 miles per hour (96 miles per day)"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How much to write.
        ///
        /// For example:
        /// ```swift
        /// VehiclePace(4.5)
        ///     .formatted(.vehiclePace(width: .abbreviated))
        /// // "4½ mph"
        ///
        /// VehiclePace(4.5)
        ///     .formatted(.vehiclePace(width: .wide))
        /// // "4½ miles per hour (108 miles per day)"
        /// ```
        public enum Width: String, CaseIterable, Codable, Sendable {
            /// Write the miles per hour with an abbreviation, as for a spelljammer.
            case abbreviated

            /// Write the miles per hour in full, with the miles per day, as for a ship.
            case wide
        }

        /// How much to write.
        public var width: Width

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - width: How much to write.
        ///   - locale: The locale of the format style.
        public init(width: Width = .wide, locale: Locale = .autoupdatingCurrent) {
            self.width = width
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

public extension VehiclePace.FormatStyle {
    /// Converts between ``VehiclePace`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: VehiclePace.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: VehiclePace) -> AttributedString {
            let number: FloatingPointFormatStyle<Double> = .number.locale(style.locale)
            let perHour = value.milesPerHour.formattedWithFraction(locale: style.locale)
                ?? value.milesPerHour.formatted(number)
            var attributed = switch style.width {
            case .abbreviated:
                AttributedString(localized: "\(perHour) mph", bundle: .module, locale: style.locale)
            case .wide:
                AttributedString(
                    localized: "\(perHour) miles per hour (\(value.milesPerDay.formatted(number)) miles per day)",
                    bundle: .module,
                    locale: style.locale,
                )
            }

            attributed.vehiclePace = value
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
    func format(_ value: VehiclePace) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == VehiclePace.FormatStyle {
    /// Returns a format style to format how far a vehicle travels.
    ///
    /// - Parameters:
    ///   - width: How much to write.
    /// - Returns: Format style.
    static func vehiclePace(width: Self.Width = .wide) -> Self {
        Self(width: width)
    }
}

public extension VehiclePace {
    /// Converts between dictionaries of ``VehiclePace`` values by ``Movement`` and their textual representations.
    ///
    /// The movement is only written when there are several.
    ///
    /// For example:
    /// ```swift
    /// ([.fly: 4, .swim: 3] as [Movement: VehiclePace])
    ///     .formatted(.vehiclePaces())
    /// // "Fly 4 mph, Swim 3 mph"
    /// ```
    struct ListFormatStyle: Foundation.FormatStyle, Sendable {
        /// Format style to use for paces.
        public private(set) var memberStyle: VehiclePace.FormatStyle

        /// How to format the movement.
        public var movement: Movement.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for paces.
        ///   - movement: How to format the movement.
        ///   - locale: The locale of the format style.
        public init(
            memberStyle: VehiclePace.FormatStyle = .vehiclePace(width: .abbreviated),
            movement: Movement.FormatStyle = .movement(),
            locale: Locale = .autoupdatingCurrent,
        ) {
            self.memberStyle = memberStyle
            self.movement = movement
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

public extension VehiclePace.ListFormatStyle {
    /// Converts between dictionaries of ``VehiclePace`` values by ``Movement`` and their attributed textual
    /// representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: VehiclePace.ListFormatStyle

        /// Formats a value, using this style.
        public func format(_ value: [Movement: VehiclePace]) -> AttributedString {
            value
                .sorted { $0.key < $1.key }
                .map { movement, pace in
                    let pace = pace.formatted(style.memberStyle.locale(style.locale).attributed)
                    guard value.count > 1 else { return pace }

                    let movement = movement.formatted(style.movement.locale(style.locale).attributed)
                    return AttributedString(
                        localized: "\(movement) \(pace)",
                        bundle: .module,
                        locale: style.locale,
                    )
                }
                .formatted(.list(type: .and, width: .narrow).locale(style.locale))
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
    func format(_ value: [Movement: VehiclePace]) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == VehiclePace.ListFormatStyle {
    /// Returns a format style to format how far a vehicle travels, for each way that it moves.
    ///
    /// - Parameter case: How to capitalize the formatted movement.
    /// - Returns: Format style.
    static func vehiclePaces(case: Movement.FormatStyle.Case = .capitalized) -> Self {
        Self(movement: .movement(case: `case`))
    }
}
