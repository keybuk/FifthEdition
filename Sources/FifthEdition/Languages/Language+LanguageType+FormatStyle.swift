//
//  Language+LanguageType+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import Foundation

public extension Language.LanguageType {
    /// Converts between ``Language/LanguageType`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Language.LanguageType.exotic
    ///     .formatted(.languageType)
    /// // "Exotic language"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - locale: The locale of the format style.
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

public extension Language.LanguageType.FormatStyle {
    /// Converts between ``Language/LanguageType`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Language.LanguageType.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Language.LanguageType) -> AttributedString {
            var attributed = switch value {
            case .exotic: AttributedString(localized: "Exotic language", bundle: .module, locale: style.locale)
            case .rare: AttributedString(localized: "Rare language", bundle: .module, locale: style.locale)
            case .secret: AttributedString(localized: "Secret language", bundle: .module, locale: style.locale)
            case .standard: AttributedString(localized: "Standard language", bundle: .module, locale: style.locale)
            }

            attributed.languageType = value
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
    func format(_ value: Language.LanguageType) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Language.LanguageType.FormatStyle {
    /// Returns a format style to format a type of language.
    static var languageType: Self { Self() }
}
