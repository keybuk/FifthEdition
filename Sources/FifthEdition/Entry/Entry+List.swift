//
//  Entry+List.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit
import RawRepresentableOptions

public extension Entry {
    /// List of items.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct List: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Items in the list.
        public var items: [Entry]

        /// Style of the list.
        public var style: Style?

        /// Number of columns to split the list into.
        public var columns: Int?

        /// Starting number for numbered lists.
        public var start: Int?
    }
}

extension Entry.List: Entry.Common {}

public extension Entry.List {
    /// Style of a list.
    ///
    /// Without a style, a list has a bullet before each item.
    @RawRepresentableOptions
    struct Style: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// List without bullets beneath its name as a caption, indenting all lines of an item but the first.
        @Option("list-caption") public static var caption: Self

        /// List numbered with decimal numbers.
        @Option("list-decimal") public static var decimal: Self

        /// List without bullets, indenting all lines of an item.
        @Option("list-hang") public static var hang: Self

        /// List without bullets, indenting all lines of an item but the first.
        @Option("list-hang-notitle") public static var hangNoTitle: Self

        /// List of the parts of a trait without bullets, indenting the first line of an item.
        @Option("list-hang-subtrait") public static var hangSubtrait: Self

        /// List numbered with lowercase Roman numerals.
        @Option("list-lower-roman") public static var lowerRoman: Self

        /// List with bullets, and all text in bold.
        @Option("list-name") public static var name: Self

        /// List without bullets, and less indentation.
        @Option("list-no-bullets") public static var noBullets: Self

        /// List numbered with uppercase Roman numerals.
        @Option("list-upper-roman") public static var upperRoman: Self
    }
}
