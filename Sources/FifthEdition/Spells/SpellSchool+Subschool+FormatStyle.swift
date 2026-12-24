//
//  SpellSchool+Subschool+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/19/26.
//

import Foundation

public extension SpellSchool.Subschool {
    /// Converts between ``SpellSchool/Subschool`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// SpellSchool.Subschool.contaminated
        ///     .formatted(.spellSubschool(case: .capitalized))
        /// // "Contaminated"
        ///
        /// SpellSchool.Subschool.contaminated
        ///     .formatted(.spellSubschool(case: .lowercased))
        /// // "contaminated"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word, as in 2024 stat blocks.
            case capitalized

            /// Use lowercase, as in 2014 stat blocks.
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
        public init(case: Case = .capitalized, locale: Locale = .autoupdatingCurrent) {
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

public extension SpellSchool.Subschool.FormatStyle {
    /// Converts between ``SpellSchool/Subschool`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: SpellSchool.Subschool.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: SpellSchool.Subschool) -> AttributedString {
            var attributed = if SpellSchool.Subschool(option: value.rawValue) != nil {
                // Capitalization of English game term not localized.
                switch style.case {
                case .capitalized: AttributedString(value.rawValue.capitalized)
                case .lowercased: AttributedString(value.rawValue.lowercased())
                }
            } else {
                // A name from another source is written as its author capitalized it.
                AttributedString(value.rawValue)
            }

            attributed.spellSubschool = value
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
    func format(_ value: SpellSchool.Subschool) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == SpellSchool.Subschool.FormatStyle {
    /// Returns a format style to format a subschool of magic.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    /// - Returns: Format style.
    static func spellSubschool(case: Self.Case = .capitalized) -> Self {
        Self(case: `case`)
    }
}

public extension SpellSchool.Subschool {
    /// Converts between collections of ``SpellSchool/Subschool`` values and their textual representations.
    ///
    /// The subschools are listed in alphabetical order.
    ///
    /// For example:
    /// ```swift
    /// let subschools: Set<SpellSchool.Subschool> = [.contaminated]
    ///
    /// subschools
    ///     .formatted(.spellSubschools())
    /// // "Contaminated"
    /// ```
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle, Sendable
        where Base.Element == SpellSchool.Subschool
    {
        /// Format style to use for values.
        public private(set) var memberStyle: SpellSchool.Subschool.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: SpellSchool.Subschool.FormatStyle = SpellSchool.Subschool.FormatStyle(),
                    locale: Locale = .autoupdatingCurrent)
        {
            self.memberStyle = memberStyle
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

public extension SpellSchool.Subschool.ListFormatStyle {
    /// Converts between collections of ``SpellSchool/Subschool`` values and their attributed textual
    /// representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: SpellSchool.Subschool.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            value.sorted()
                .map { subschool in
                    subschool.formatted(style.memberStyle.locale(style.locale).attributed)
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
    func format(_ value: Base) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle {
    /// Returns a format style to format collections of subschools of magic.
    ///
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func spellSubschools<Base>(memberStyle: SpellSchool.Subschool.FormatStyle) -> Self
        where Self == SpellSchool.Subschool.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format collections of subschools of magic.
    ///
    /// - Returns: Format style.
    static func spellSubschools<Base>() -> Self where Self == SpellSchool.Subschool.ListFormatStyle<Base> {
        Self(memberStyle: SpellSchool.Subschool.FormatStyle())
    }
}
