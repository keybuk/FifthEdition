//
//  Psionic+Mode+Concentration+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation

public extension Psionic.Mode.Concentration {
    /// Converts between ``Psionic/Mode/Concentration`` values and their textual representations.
    ///
    /// The text is abbreviated, as in the heading of a mode.
    ///
    /// For example:
    /// ```swift
    /// Psionic.Mode.Concentration(10, .minute)
    ///     .formatted(.psionicConcentration)
    /// // "conc., 10 min."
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

public extension Psionic.Mode.Concentration.FormatStyle {
    /// Converts between ``Psionic/Mode/Concentration`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Psionic.Mode.Concentration.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Psionic.Mode.Concentration) -> AttributedString {
            let number = value.number.formatted(.number.locale(style.locale))
            var attributed = switch value.unit {
            case .hour: AttributedString(localized: "conc., \(number) hr.", bundle: .module, locale: style.locale)
            case .minute: AttributedString(localized: "conc., \(number) min.", bundle: .module, locale: style.locale)
            case .round: AttributedString(localized: "conc., \(number) rnd.", bundle: .module, locale: style.locale)
            default: AttributedString(
                    localized: "conc., \(number) \(value.unit.rawValue).",
                    bundle: .module,
                    locale: style.locale,
                )
            }

            attributed.psionicConcentration = value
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
    func format(_ value: Psionic.Mode.Concentration) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Psionic.Mode.Concentration.FormatStyle {
    /// Returns a format style to format how long a character can concentrate on a mode.
    static var psionicConcentration: Self {
        Self()
    }
}
