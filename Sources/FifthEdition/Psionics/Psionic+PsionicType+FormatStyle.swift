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

public extension Psionic.PsionicType.FormatStyle {
    /// Converts between ``Psionic/PsionicType`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Psionic.PsionicType.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Psionic.PsionicType) -> AttributedString {
            // Capitalization of English game term not localized.
            var attributed = AttributedString(value.rawValue)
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
}
