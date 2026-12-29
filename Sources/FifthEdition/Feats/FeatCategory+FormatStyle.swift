//
//  FeatCategory+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension FeatCategory {
    /// Converts between ``FeatCategory`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to inflect the formatted value.
        ///
        /// For example:
        /// ```swift
        /// FeatCategory.origin
        ///     .formatted(.featCategory(form: .singular))
        /// // "Origin Feat"
        ///
        /// FeatCategory.origin
        ///     .formatted(.featCategory(form: .plural))
        /// // "Origin Feats"
        /// ```
        public enum Form: String, CaseIterable, Codable, Sendable {
            /// One feat, as in the text under the name of a feat.
            case singular

            /// Several feats, as in a prerequisite for more than one.
            case plural
        }

        /// How to inflect the formatted value.
        public var form: Form

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - form: How to inflect the formatted value.
        ///   - locale: The locale of the format style.
        public init(form: Form = .singular, locale: Locale = .autoupdatingCurrent) {
            self.form = form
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

public extension FeatCategory.FormatStyle {
    /// Converts between ``FeatCategory`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: FeatCategory.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: FeatCategory) -> AttributedString {
            // Capitalization of English game term not localized.
            let isKnown = FeatCategory(option: value.rawValue) != nil
            let category = if isKnown { value.rawValue.capitalized } else { value.rawValue }
            var attributed = switch (value, style.form) {
            case (.paladinFightingStyle, _), (.rangerFightingStyle, _): AttributedString(category)
            case (_, .singular): AttributedString(localized: "\(category) Feat", bundle: .module, locale: style.locale)
            case (_, .plural): AttributedString(localized: "\(category) Feats", bundle: .module, locale: style.locale)
            }

            attributed.featCategory = value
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
    func format(_ value: FeatCategory) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == FeatCategory.FormatStyle {
    /// Returns a format style to format the category of a feat.
    ///
    /// - Parameters:
    ///   - form: How to inflect the formatted value.
    /// - Returns: Format style.
    static func featCategory(form: Self.Form = .singular) -> Self {
        Self(form: form)
    }
}
