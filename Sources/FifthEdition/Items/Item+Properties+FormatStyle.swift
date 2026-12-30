//
//  Item+Properties+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Item.Properties {
    /// Converts between ``Item/Properties`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Item.Properties(range: .init(20, long: 60), values: [Sourced(.light), Sourced(.thrown)])
    ///     .formatted(.itemProperties())
    /// // "Light, Thrown (Range 20/60)"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// Item.Properties(range: .init(20, long: 60), values: [Sourced(.thrown)])
        ///     .formatted(.itemProperties(case: .titleCased))
        /// // "Thrown (Range 20/60)"
        ///
        /// Item.Properties(range: .init(20, long: 60), values: [Sourced(.thrown)])
        ///     .formatted(.itemProperties(case: .lowercased))
        /// // "thrown (range 20/60)"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word but the short ones such as "of", as in 2024 books.
            case titleCased

            /// Use lowercase, as in 2014 books.
            case lowercased
        }

        /// Whether to show the type of ammunition that a weapon shoots.
        ///
        /// For example:
        /// ```swift
        /// Item.Properties(ammunition: "Arrow|XPHB", range: .init(80, long: 320), values: [Sourced(.ammunition)])
        ///     .formatted(.itemProperties(ammunition: .shown))
        /// // "Ammunition (Range 80/320; Arrow)"
        ///
        /// Item.Properties(ammunition: "Arrow|XPHB", range: .init(80, long: 320), values: [Sourced(.ammunition)])
        ///     .formatted(.itemProperties(ammunition: .hidden))
        /// // "Ammunition (Range 80/320)"
        /// ```
        public enum Ammunition: String, CaseIterable, Codable, Sendable {
            /// Show the type of ammunition, as in 2024 books.
            case shown

            /// Leave out the type of ammunition, as in 2014 books.
            case hidden
        }

        /// How to capitalize the formatted value.
        public var `case`: Case

        /// Whether to show the type of ammunition that a weapon shoots.
        public var ammunition: Ammunition

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the formatted value.
        ///   - ammunition: Whether to show the type of ammunition that a weapon shoots.
        ///   - locale: The locale of the format style.
        public init(
            case: Case = .titleCased,
            ammunition: Ammunition = .shown,
            locale: Locale = .autoupdatingCurrent,
        ) {
            self.case = `case`
            self.ammunition = ammunition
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

public extension Item.Properties.FormatStyle {
    /// Converts between ``Item/Properties`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Item.Properties.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Item.Properties) -> AttributedString {
            var properties = value.values
                .sorted { ($0.value.printedName, $0) < ($1.value.printedName, $1) }
                .map { style.format($0, of: value) }

            // A range or a second roll that isn't part of one of the properties still has to be known.
            let names = Set(value.values.map(\.value))
            if names.isDisjoint(with: [.ammunition, .firearmAmmunition, .thrown]), let range = value.range {
                properties.append(style.range(range))
            }
            if !names.contains(.versatile), let versatileDamage = value.versatileDamage {
                properties.append(AttributedString(
                    localized: "alt. \(style.damage(versatileDamage))",
                    bundle: .module,
                    locale: style.locale,
                ))
            }

            let separator = AttributedString(localized: ", ", bundle: .module, locale: style.locale)
            return properties.dropFirst().reduce(properties.first ?? AttributedString()) { $0 + separator + $1 }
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
    func format(_ value: Item.Properties) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Item.Properties.FormatStyle {
    /// Returns a format style to format the properties of a weapon.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    ///   - ammunition: Whether to show the type of ammunition that a weapon shoots.
    /// - Returns: Format style.
    static func itemProperties(case: Self.Case = .titleCased, ammunition: Self.Ammunition = .shown) -> Self {
        Self(case: `case`, ammunition: ammunition)
    }
}

private extension Item.Properties.FormatStyle {
    /// Returns a property with the amounts that it needs.
    /// - Parameters:
    ///   - property: Property to format.
    ///   - value: Properties that have the amounts.
    /// - Returns: The formatted property.
    func format(_ property: Sourced<ItemProperty>, of value: Item.Properties) -> AttributedString {
        // Capitalization of English game term not localized.
        var attributed = switch `case` {
        case .titleCased: AttributedString(property.value.printedName).titleCased
        case .lowercased: AttributedString(property.value.printedName.lowercased())
        }
        attributed.reference = .content(.itemProperty, name: property.uid.name, source: property.source)
        attributed.itemProperty = property.value

        var details: [AttributedString] = switch property.value {
        case .ammunition, .firearmAmmunition:
            // Ammunition (Range 80/320; Arrow)
            [value.range.map(range), ammunition == .shown ? value.ammunition.map(name) : nil].compactMap(\.self)
        case .thrown:
            // Thrown (Range 20/60)
            [value.range.map(range)].compactMap(\.self)
        case .versatile:
            // Versatile (1d10)
            [value.versatileDamage.map(damage)].compactMap(\.self)
        case .reload:
            // Reload (6 Shots)
            [value.reload.map(shots)].compactMap(\.self)
        default:
            []
        }
        if let note = property.note {
            details.append(AttributedString(note))
        }
        guard let first = details.first else { return attributed }

        let separator = AttributedString(localized: "; ", bundle: .module, locale: locale)
        let detail = details.dropFirst().reduce(first) { $0 + separator + $1 }
        return attributed + AttributedString(" ") + detail.formatted(.group(type: .parens))
    }

    /// Returns the name of a type of ammunition.
    /// - Parameter ammunition: Item that is the ammunition.
    /// - Returns: Name of the item, which refers to it.
    func name(ammunition: UID) -> AttributedString {
        var attributed = AttributedString(ammunition.name)
        attributed.reference = .content(.item, name: ammunition.name, source: ammunition.source)
        // Capitalization of English game term not localized.
        return switch `case` {
        case .titleCased: attributed.titleCased
        case .lowercased: attributed.lowercased()
        }
    }

    /// Returns the roll for damage with both hands.
    /// - Parameter damage: Damage of the weapon.
    /// - Returns: The dice, which roll the damage.
    func damage(_ damage: Dice) -> AttributedString {
        damage.formatted(.dice(roll: .damage(.dice(damage), name: nil, type: nil)).attributed.locale(locale))
    }

    /// Returns the range of a weapon.
    /// - Parameter range: Range of the weapon.
    /// - Returns: The formatted range.
    func range(_ range: Item.WeaponRange) -> AttributedString {
        let normal = range.normal.formatted(.number.locale(locale))
        let distances = range.long.map { "\(normal)/\($0.formatted(.number.locale(locale)))" } ?? normal
        return switch `case` {
        case .titleCased: AttributedString(localized: "Range \(distances)", bundle: .module, locale: locale)
        case .lowercased: AttributedString(localized: "range \(distances)", bundle: .module, locale: locale)
        }
    }

    /// Returns how many shots a weapon has before it needs to be reloaded.
    /// - Parameter count: Number of shots.
    /// - Returns: The formatted number.
    func shots(_ count: Int) -> AttributedString {
        let count = count.formatted(.number.locale(locale))
        return switch `case` {
        case .titleCased: AttributedString(localized: "\(count) Shots", bundle: .module, locale: locale)
        case .lowercased: AttributedString(localized: "\(count) shots", bundle: .module, locale: locale)
        }
    }
}

private extension ItemProperty {
    /// Name of the property as the books print it, which doesn't tell the two kinds of ammunition apart.
    var printedName: String {
        if self == .firearmAmmunition { "Ammunition" } else { rawValue }
    }
}
