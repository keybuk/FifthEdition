//
//  Psionic+PsionicType+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation

public extension Psionic.PsionicType {
    /// Converts between ``Psionic/PsionicType`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Psionic.PsionicType.discipline
    ///     .formatted(.psionicType)
    /// // "Discipline"
    /// ```
    ///
    /// Homebrew has types of its own, which are formatted as their tag unless given a name:
    /// ```swift
    /// let type = Psionic.PsionicType(rawValue: "GD")
    ///
    /// type.formatted(.psionicType)
    /// // "GD"
    ///
    /// type.formatted(.psionicType(names: [type: "Greater Discipline"]))
    /// // "Greater Discipline"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// Names of types that are known only by their tag.
        public var names: [Psionic.PsionicType: String]

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - names: Names of types that are known only by their tag.
        ///   - locale: The locale of the format style.
        public init(names: [Psionic.PsionicType: String] = [:], locale: Locale = .autoupdatingCurrent) {
            self.names = names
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

extension Psionic.PsionicType.FormatStyle: Codable {
    enum CodingKeys: String, CodingKey {
        case names
        case locale
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // A type of psionic has no coding without a configuration, so the names are coded by the raw value of each.
        names = try container.decode([String: String].self, forKey: .names)
            .reduce(into: [:]) { $0[Psionic.PsionicType(rawValue: $1.key)] = $1.value }
        locale = try container.decode(Locale.self, forKey: .locale)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        let names: [String: String] = names.reduce(into: [:]) { $0[$1.key.rawValue] = $1.value }
        try container.encode(names, forKey: .names)
        try container.encode(locale, forKey: .locale)
    }
}

public extension Psionic.PsionicType.FormatStyle {
    /// Converts between ``Psionic/PsionicType`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Psionic.PsionicType.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Psionic.PsionicType) -> AttributedString {
            // Capitalization of English game term not localized.
            var attributed = AttributedString(style.names[value] ?? value.rawValue)
            attributed.psionicType = value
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
    func format(_ value: Psionic.PsionicType) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Psionic.PsionicType.FormatStyle {
    /// Returns a format style to format a type of psionic.
    static var psionicType: Self {
        Self()
    }

    /// Returns a format style to format a type of psionic.
    ///
    /// - Parameter names: Names of types that are known only by their tag.
    static func psionicType(names: [Psionic.PsionicType: String]) -> Self {
        Self(names: names)
    }
}
