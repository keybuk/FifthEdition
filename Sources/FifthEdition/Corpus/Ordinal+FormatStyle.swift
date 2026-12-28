//
//  Ordinal+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation

public extension Ordinal {
    /// Converts between ``Ordinal`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Ordinal.chapter(1)
    ///     .formatted(.ordinal())
    /// // "Chapter 1"
    ///
    /// Ordinal.appendix("A")
    ///     .formatted(.ordinal())
    /// // "Appendix A"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How much of the type of the entry to spell out.
        ///
        /// For example:
        /// ```swift
        /// Ordinal.chapter(1)
        ///     .formatted(.ordinal(width: .wide))
        /// // "Chapter 1"
        ///
        /// Ordinal.chapter(1)
        ///     .formatted(.ordinal(width: .abbreviated))
        /// // "Ch. 1"
        /// ```
        public enum Width: String, CaseIterable, Codable, Sendable {
            /// Spell out the type, as in the headings of a book.
            case wide

            /// Abbreviate the type when it is a long word, as in a narrow list of contents.
            case abbreviated
        }

        /// How much of the type of the entry to spell out.
        public var width: Width

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - width: How much of the type of the entry to spell out.
        ///   - locale: The locale of the format style.
        public init(width: Width = .wide, locale: Locale = .autoupdatingCurrent) {
            self.width = width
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

public extension Ordinal.FormatStyle {
    /// Converts between ``Ordinal`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Ordinal.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Ordinal) -> AttributedString {
            var attributed = switch (value, style.width) {
            case let (.chapter(page?), .wide): style.localized("Chapter \(style.text(of: page))")
            case (.chapter(nil), .wide): style.localized("Chapter")
            case let (.chapter(page?), .abbreviated): style.localized("Ch. \(style.text(of: page))")
            case (.chapter(nil), .abbreviated): style.localized("Ch.")
            case let (.appendix(page?), .wide): style.localized("Appendix \(style.text(of: page))")
            case (.appendix(nil), .wide): style.localized("Appendix")
            case let (.appendix(page?), .abbreviated): style.localized("App. \(style.text(of: page))")
            case (.appendix(nil), .abbreviated): style.localized("App.")
            case let (.part(page?), _): style.localized("Part \(style.text(of: page))")
            case (.part(nil), _): style.localized("Part")
            case let (.episode(page?), .wide): style.localized("Episode \(style.text(of: page))")
            case (.episode(nil), .wide): style.localized("Episode")
            case let (.episode(page?), .abbreviated): style.localized("Ep. \(style.text(of: page))")
            case (.episode(nil), .abbreviated): style.localized("Ep.")
            case let (.level(page?), _): style.localized("Level \(style.text(of: page))")
            case (.level(nil), _): style.localized("Level")
            case let (.section(page?), .wide): style.localized("Section \(style.text(of: page))")
            case (.section(nil), .wide): style.localized("Section")
            case let (.section(page?), .abbreviated): style.localized("Sec. \(style.text(of: page))")
            case (.section(nil), .abbreviated): style.localized("Sec.")
            }

            attributed.ordinal = value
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
    func format(_ value: Ordinal) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Ordinal.FormatStyle {
    /// Returns a format style to format the type and ordinal of an entry in the table of contents.
    ///
    /// - Parameters:
    ///   - width: How much of the type of the entry to spell out.
    /// - Returns: Format style.
    static func ordinal(width: Self.Width = .wide) -> Self {
        Self(width: width)
    }
}

private extension Ordinal.FormatStyle {
    /// Localizes a string in the locale of the format style.
    /// - Parameter key: String to localize.
    /// - Returns: The localized string.
    func localized(_ key: String.LocalizationValue) -> AttributedString {
        AttributedString(localized: key, bundle: .module, locale: locale)
    }

    /// Returns the text of the number or letter of an entry.
    /// - Parameter page: Number or letter.
    /// - Returns: The number formatted in the locale of the format style, or the letter as it is written.
    func text(of page: Page) -> String {
        switch page {
        case let .number(number): number.formatted(.number.locale(locale))
        case let .numeral(numeral): numeral
        }
    }
}
