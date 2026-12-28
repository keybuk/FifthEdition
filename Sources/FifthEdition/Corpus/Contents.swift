//
//  Contents.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/2/26.
//

import MemberwiseInit

/// Table of contents.
public struct Contents: Equatable, Hashable, Sendable {
    /// Name of the entry in the table of contents.
    public var name: String

    /// Type and ordinal of the entry.
    public var ordinal: Ordinal?

    /// Headings within the entry.
    public var headers: [Header]

    /// Initialize corpus contents.
    /// - Parameters:
    ///   - name: Name of the entry in the table of contents.
    ///   - ordinal: Type and ordinal of the entry.
    ///   - headers: Headings within the entry.
    public init(_ name: String,
                ordinal: Ordinal? = nil,
                headers: Header...)
    {
        self.name = name
        self.ordinal = ordinal
        self.headers = headers
    }
}

/// Sub-headings of the table of contents
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Header: Equatable, Hashable, Sendable {
    /// Heading.
    @Init(label: "_")
    public var header: String

    /// Depth of heading.
    public var depth: Int?

    /// Relative index of heading.
    ///
    /// For example, if there are two `"Treasure"` headings with a table of contents entry, and you wish the entry to
    /// link to the second instance, set ``index`` to `1`.
    public var index: Int?

    /// Stat block that the heading is of, rather than of a section of text.
    public var statblock: Statblock?
}

extension Header: ExpressibleByStringLiteral {
    /// Initialize ``header`` from a string literal.
    public init(stringLiteral value: String) {
        self.init(value)
    }
}

public extension Header {
    /// Stat block that a heading in the table of contents is of.
    enum Statblock: Equatable, Hashable, Sendable {
        /// Stat block of the content referred to, such as a creature or subclass.
        case content(MarkupReference)

        /// Stat block of content of any kind that has the text of the heading as its name.
        ///
        /// The source is that of the content, or `nil` when it has the source of the book or adventure.
        case named(source: String?)
    }
}

/// Type and ordinal of an entry in the table of contents.
public enum Ordinal: Equatable, Hashable, Sendable {
    /// Chapter, with its number.
    case chapter(Page? = nil)

    /// Appendix, with its letter or number.
    case appendix(Page? = nil)

    /// Part, with its number.
    case part(Page? = nil)

    /// Episode, with its number.
    case episode(Page? = nil)

    /// Level, with its number.
    case level(Page? = nil)

    /// Section, with its number.
    case section(Page? = nil)
}
