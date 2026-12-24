//
//  ArmorClass+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/12/26.
//

import Foundation

public extension ArmorClass {
    /// Converts between ``ArmorClass`` values and their textual representations.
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

public extension ArmorClass.FormatStyle {
    /// Converts between ``ArmorClass`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: ArmorClass.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: ArmorClass) -> AttributedString {
            var attributed: AttributedString
            switch value {
            case let .ac(ac, from, condition, inParens):
                attributed = ac.formatted(.number.locale(style.locale).attributed)

                if let from {
                    attributed += " "
                    attributed += from
                        .map { MarkupFormatStyle(locale: style.locale).attributed.format($0) }
                        .formatted(.group(style: .list(type: .and, width: .narrow)).locale(style.locale))
                }

                if let condition {
                    attributed += " "
                    attributed += MarkupFormatStyle(locale: style.locale).attributed.format(condition)
                }

                if inParens {
                    attributed = attributed.formatted(.group(type: .parens).locale(style.locale))
                }
            case let .special(special):
                attributed = AttributedString(special)
            }

            attributed.armorClass = value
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
    func format(_ value: ArmorClass) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == ArmorClass.FormatStyle {
    /// Returns a format style to format an armor class.
    static var armorClass: Self {
        Self()
    }
}

public extension ArmorClass {
    /// Converts between sequences of ``ArmorClass`` values and their textual representations.
    struct ListFormatStyle<Base: Sequence>: Foundation.FormatStyle, Sendable
        where Base.Element == ArmorClass
    {
        /// Format style to use for values.
        public private(set) var memberStyle: ArmorClass.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: ArmorClass.FormatStyle, locale: Locale = .autoupdatingCurrent) {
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

public extension ArmorClass.ListFormatStyle {
    /// Converts between sequences of ``ArmorClass`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: ArmorClass.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            value
                .map { armorClass in
                    armorClass.formatted(style.memberStyle.locale(style.locale).attributed)
                }
                .reduce(into: AttributedString()) { partialResult, attributedArmorClass in
                    if partialResult.characters.isEmpty {
                        partialResult += attributedArmorClass
                    } else if String(partialResult.characters).hasSuffix(")"),
                              String(attributedArmorClass.characters).hasPrefix("(")
                    {
                        partialResult.characters.removeLast()
                        partialResult += AttributedString(localized: "; ", bundle: .module, locale: style.locale)

                        var attributedArmorClass = attributedArmorClass
                        attributedArmorClass.characters.removeFirst()

                        partialResult += attributedArmorClass
                    } else if String(attributedArmorClass.characters).hasPrefix("(") {
                        partialResult += " "
                        partialResult += attributedArmorClass
                    } else {
                        partialResult += AttributedString(localized: ", ", bundle: .module, locale: style.locale)
                        partialResult += attributedArmorClass
                    }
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
    /// Returns a format style to format sequences of armor classes.
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func armorClasses<Base>(memberStyle: ArmorClass.FormatStyle) -> Self
        where Self == ArmorClass.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format sequences of armor classes.
    /// - Returns: Format style.
    static func armorClasses<Base>() -> Self where Self == ArmorClass.ListFormatStyle<Base> {
        Self(memberStyle: ArmorClass.FormatStyle())
    }
}
