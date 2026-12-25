//
//  Entry+Statblock+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Entry.Statblock {
    /// Converts between ``Entry/Statblock`` values and their textual representations.
    ///
    /// A statblock is formatted as its display name, or otherwise the name of the content it is for, with a note when
    /// that is descriptive text. Its attributed text refers to the content in the same way as a tag in inline markup,
    /// see <doc:Markup>.
    ///
    /// For example:
    /// ```swift
    /// Entry.Statblock(name: "Goblin", source: "MM", tag: "creature")
    ///     .formatted(.statblock)
    /// // "Goblin"
    ///
    /// Entry.Statblock(name: "Goblin", source: "MM", prop: "monsterFluff")
    ///     .formatted(.statblock)
    /// // "Goblin (Info)"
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

    /// Returns a value formatted using the specified style.
    func formatted<S: Foundation.FormatStyle>(_ style: S) -> S.FormatOutput where S.FormatInput == Self {
        style.format(self)
    }
}

public extension Entry.Statblock.FormatStyle {
    /// Converts between ``Entry/Statblock`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Entry.Statblock.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Entry.Statblock) -> AttributedString {
            var attributed = if let displayName = value.displayName {
                AttributedString(displayName)
            } else if let name = value.name, value.entity?.isFluff == true {
                AttributedString(localized: "\(name) (Info)", bundle: .module, locale: style.locale)
            } else {
                AttributedString(value.name ?? value.abbreviation ?? "")
            }
            attributed.reference = value.reference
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
    func format(_ value: Entry.Statblock) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Entry.Statblock.FormatStyle {
    /// Returns a format style to format the name of a statblock.
    static var statblock: Self {
        Self()
    }
}
