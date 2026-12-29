//
//  ToolProficienciesFormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

/// Converts between the tools that a class gives proficiency with and their textual representations.
///
/// The value holds text with inline markup, see <doc:Markup>, as in ``CharacterClass/StartingProficiencies/tools``.
///
/// For example:
/// ```swift
/// ["{@item Thieves' Tools|XPHB}", "{@item Tinker's Tools|XPHB}"]
///     .formatted(.toolProficiencies())
/// // "Thieves' Tools and Tinker's Tools"
/// ```
public struct ToolProficienciesFormatStyle: FormatStyle, Sendable {
    /// How to write the list of tools.
    ///
    /// For example:
    /// ```swift
    /// ["thieves' tools", "tinker's tools"]
    ///     .formatted(.toolProficiencies(list: .conjoined))
    /// // "thieves' tools and tinker's tools"
    ///
    /// ["thieves' tools", "tinker's tools"]
    ///     .formatted(.toolProficiencies(list: .sentence))
    /// // "Thieves' tools, tinker's tools"
    /// ```
    public enum List: String, CaseIterable, Codable, Sendable {
        /// Join the tools with "and" and leave their case as written, as in 2024 books.
        case conjoined

        /// Separate the tools with commas and capitalize the first letter, as in 2014 books.
        case sentence
    }

    /// How to write the list of tools.
    public var list: List

    /// The locale of the format style.
    public var locale: Locale

    /// Creates a format style.
    ///
    /// - Parameters:
    ///   - list: How to write the list of tools.
    ///   - locale: The locale of the format style.
    public init(list: List = .conjoined, locale: Locale = .autoupdatingCurrent) {
        self.list = list
        self.locale = locale
    }

    /// Modifies the format style to use the specified locale.
    public func locale(_ locale: Locale) -> Self {
        var new = self
        new.locale = locale
        return new
    }
}

public extension ToolProficienciesFormatStyle {
    /// Converts between the tools that a class gives proficiency with and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: ToolProficienciesFormatStyle

        /// Formats a value, using this style.
        public func format(_ value: [String]) -> AttributedString {
            let tools = value.map { $0.formatted(.markup.attributed.locale(style.locale)) }

            // Capitalization of English game term not localized.
            return switch style.list {
            case .conjoined: tools.formatted(.list(type: .and).locale(style.locale))
            case .sentence: tools.formatted(.list(type: .and, width: .narrow).locale(style.locale)).sentenceCased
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
    func format(_ value: [String]) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == ToolProficienciesFormatStyle {
    /// Returns a format style to format the tools that a class gives proficiency with.
    ///
    /// - Parameter list: How to write the list of tools.
    /// - Returns: Format style.
    static func toolProficiencies(list: Self.List = .conjoined) -> Self {
        Self(list: list)
    }
}
