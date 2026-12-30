//
//  Item+Attunement+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Item.Attunement {
    /// Converts between ``Item/Attunement`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Item.Attunement(requirement: .restricted("by a wizard"))
    ///     .formatted(.itemAttunement())
    /// // "Requires Attunement by a Wizard"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// Item.Attunement(requirement: .anyone)
        ///     .formatted(.itemAttunement(case: .titleCased))
        /// // "Requires Attunement"
        ///
        /// Item.Attunement(requirement: .anyone)
        ///     .formatted(.itemAttunement(case: .lowercased))
        /// // "requires attunement"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word but the short ones such as "of", as in 2024 books.
            case titleCased

            /// Use lowercase, as in 2014 books.
            case lowercased
        }

        /// How to capitalize the formatted value.
        public var `case`: Case

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the formatted value.
        ///   - locale: The locale of the format style.
        public init(case: Case = .titleCased, locale: Locale = .autoupdatingCurrent) {
            self.case = `case`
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

public extension Item.Attunement.FormatStyle {
    /// Converts between ``Item/Attunement`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Item.Attunement.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Item.Attunement) -> AttributedString {
            var attributed = switch value.requirement {
            case .anyone:
                AttributedString(localized: "Requires Attunement", bundle: .module, locale: style.locale)
            case .optional:
                AttributedString(localized: "Attunement Optional", bundle: .module, locale: style.locale)
            case let .restricted(text):
                // The text may hold markup, such as the class that can attune.
                AttributedString(
                    localized: "Requires Attunement \(text.formatted(.markup.attributed.locale(style.locale)))",
                    bundle: .module,
                    locale: style.locale,
                )
            }

            // Capitalization of English game term not localized.
            attributed = switch style.case {
            case .titleCased: attributed.titleCased
            case .lowercased: attributed.lowercased()
            }

            attributed.itemAttunement = value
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
    func format(_ value: Item.Attunement) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Item.Attunement.FormatStyle {
    /// Returns a format style to format what a character needs in order to attune to an item.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    /// - Returns: Format style.
    static func itemAttunement(case: Self.Case = .titleCased) -> Self {
        Self(case: `case`)
    }
}
