//
//  SenseRange+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

import Foundation

public extension SenseRange {
    /// Converts between ``SenseRange`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to format the sense.
        public var sense: Sense.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - style: How to format the sense.
        ///   - locale: The locale of the format style.
        public init(style: Sense.FormatStyle, locale: Locale = .autoupdatingCurrent) {
            sense = style
            self.locale = locale
        }

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the formatted value.
        ///   - locale: The locale of the format style.
        public init(case: Sense.FormatStyle.Case = .capitalized, locale: Locale = .autoupdatingCurrent) {
            sense = Sense.FormatStyle(case: `case`)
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

public extension SenseRange.FormatStyle {
    /// Converts between ``SenseRange`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: SenseRange.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: SenseRange) -> AttributedString {
            var attributed: AttributedString
            switch value {
            case let .sense(sense, range, note):
                attributed = AttributedString(
                    localized: "\(sense, format: style.sense.attributed) \(range, format: .number.attributed) ft.",
                    bundle: .module,
                    locale: style.locale,
                )

                if let note {
                    attributed += " "
                    attributed += MarkupFormatStyle(locale: style.locale).attributed.format(note)
                }
            case let .special(special):
                attributed = MarkupFormatStyle(locale: style.locale).attributed.format(special)
            }

            attributed.senseRange = value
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
    func format(_ value: SenseRange) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == SenseRange.FormatStyle {
    /// Returns a format style to format the range of a sense.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted sense.
    /// - Returns: Formatted value.
    static func senseRange(case: Sense.FormatStyle.Case = .capitalized) -> Self {
        Self(case: `case`)
    }
}

public extension SenseRange {
    /// Converts between collections of ``SenseRange`` values and their textual representations.
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle, Sendable
        where Base.Element == SenseRange
    {
        /// Format style to use for values.
        private(set) var memberStyle: SenseRange.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: SenseRange.FormatStyle, locale: Locale = .autoupdatingCurrent) {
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

public extension SenseRange.ListFormatStyle {
    /// Converts between collections of ``SenseRange`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: SenseRange.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            value
                .sorted()
                .map { sense in
                    sense.formatted(style.memberStyle.locale(style.locale).attributed)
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
    /// Returns a format style to format collections of the ranges of senses.
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func senseRanges<Base>(memberStyle: SenseRange.FormatStyle) -> Self
        where Self == SenseRange.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format collections of the ranges of senses.
    /// - Parameters:
    ///   - case: How to capitalize the formatted sense.
    /// - Returns: Format style.
    static func senseRanges<Base>(case: Sense.FormatStyle.Case = .capitalized) -> Self
        where Self == SenseRange.ListFormatStyle<Base>
    {
        Self(memberStyle: SenseRange.FormatStyle(case: `case`))
    }
}
