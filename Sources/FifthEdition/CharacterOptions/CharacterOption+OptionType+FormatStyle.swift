//
//  CharacterOption+OptionType+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension CharacterOption.OptionType {
    /// Converts between ``CharacterOption/OptionType`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// CharacterOption.OptionType.supernaturalGift
    ///     .formatted(.characterOptionType)
    /// // "Supernatural Gift"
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

public extension CharacterOption.OptionType.FormatStyle {
    /// Converts between ``CharacterOption/OptionType`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: CharacterOption.OptionType.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: CharacterOption.OptionType) -> AttributedString {
            // Capitalization of English game term not localized.
            var attributed = AttributedString(value.rawValue)
            attributed.characterOptionType = value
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
    func format(_ value: CharacterOption.OptionType) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == CharacterOption.OptionType.FormatStyle {
    /// Returns a format style to format the type of a character option.
    static var characterOptionType: Self {
        Self()
    }
}

public extension CharacterOption.OptionType {
    /// Converts between collections of ``CharacterOption/OptionType`` values and their textual representations.
    ///
    /// The types are in alphabetical order.
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle,
        Sendable where Base.Element == CharacterOption.OptionType
    {
        /// Format style to use for values.
        public private(set) var memberStyle: CharacterOption.OptionType.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: CharacterOption.OptionType.FormatStyle, locale: Locale = .autoupdatingCurrent) {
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

public extension CharacterOption.OptionType.ListFormatStyle {
    /// Converts between collections of ``CharacterOption/OptionType`` values and their attributed textual
    /// representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: CharacterOption.OptionType.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            let attributed = style.memberStyle.locale(style.locale).attributed
            return value.sorted().enumerated().reduce(into: AttributedString()) { types, type in
                if type.offset > 0 {
                    types.append(AttributedString("/"))
                }
                types.append(attributed.format(type.element))
            }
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
    /// Returns a format style to format the types of a character option.
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func characterOptionTypes<Base>(memberStyle: CharacterOption.OptionType.FormatStyle) -> Self
        where Self == CharacterOption.OptionType.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format the types of a character option.
    /// - Returns: Format style.
    static func characterOptionTypes<Base>() -> Self where Self == CharacterOption.OptionType.ListFormatStyle<Base> {
        Self(memberStyle: CharacterOption.OptionType.FormatStyle())
    }
}
