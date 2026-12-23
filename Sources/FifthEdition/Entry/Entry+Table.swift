//
//  Entry+Table.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit
import RawRepresentableOptions

public extension Entry {
    /// Table.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Table: Equatable, Hashable, Sendable {
        /// Column label: either a plain string or a header cell.
        ///
        /// The plain string may contain inline markup, see <doc:Markup>.
        public enum Label: Equatable, Hashable, Sendable {
            /// Plain text label.
            case string(String)

            /// Header cell with its own width and style.
            case header(HeaderCell)
        }

        /// Table row: either a plain array of cells or a styled row.
        public enum RowItem: Equatable, Hashable, Sendable {
            /// Plain row of cells.
            case cells([Entry])

            /// Row with its own style.
            case row(Row)
        }

        /// Table row with styling.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct Row: Equatable, Hashable, Sendable {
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

            /// Style of the row.
            public var style: Style?

            /// Cells of the row.
            public var row: [Entry]
        }

        /// Column header cell.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct HeaderCell: Equatable, Hashable, Sendable {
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

            /// Header text, which may contain inline markup, see <doc:Markup>.
            public var entry: String

            /// Number of columns spanned by the header.
            public var width: Int?

            /// Style of the columns the header spans.
            public var style: ColumnStyle?
        }

        /// Table cell with roll or width information.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct Cell: Equatable, Hashable, Sendable {
            /// Dice roll result matched by a cell.
            ///
            /// ## Formatting
            /// Format as a string with ``FormatStyle``, or as an attributed string with ``FormatStyle/Attributed``.
            /// ```swift
            /// Entry.Table.Cell.Roll.range(min: 1, max: 4).formatted()
            /// // "1–4"
            ///
            /// Entry.Table.Cell.Roll.range(min: 97, max: 0, pad: true).formatted()
            /// // "97–00"
            /// ```
            public enum Roll: Equatable, Hashable, Sendable {
                /// Cell matches any roll from `min` to `max` inclusive; `pad` is `true` when the numbers are
                /// zero-padded to two digits, e.g. `01–05`.
                case range(min: Int, max: Int, pad: Bool? = nil)

                /// Cell matches a single roll; `pad` is `true` when the number is zero-padded to two digits, e.g. `07`.
                case exact(Int, pad: Bool? = nil)
            }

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

            /// Cell content.
            public var entry: Entry?

            /// Number of columns spanned by the cell.
            public var width: Int?

            /// Dice roll result matched by the cell.
            public var roll: Roll?
        }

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

        /// Caption shown above the table.
        public var caption: String?

        /// Entries shown before the table (homebrew).
        public var intro: [Entry] = []

        /// Entries shown after the table (homebrew).
        public var outro: [Entry] = []

        /// Whether alternate rows are striped.
        public var isStriped: Bool?

        /// Whether a rolled result constructs a name from multiple columns.
        public var isNameGenerator: Bool?

        /// Rendering style.
        public var style: String?

        /// Column labels.
        public var colLabels: [Label] = []

        /// Multiple rows of column labels.
        public var colLabelRows: [[Label]] = []

        /// Styles of the columns, giving their widths and the alignment of their text.
        public var colStyles: [ColumnStyle] = []

        /// Row labels.
        public var rowLabels: [String] = []

        /// Row styles.
        public var rowStyles: [String] = []

        /// Rows of the table.
        public var rows: [RowItem]

        /// Footnotes shown below the table.
        public var footnotes: [Entry] = []
    }
}

extension Entry.Table: Entry.Common {}
extension Entry.Table.Row: Entry.Common {}
extension Entry.Table.HeaderCell: Entry.Common {}
extension Entry.Table.Cell: Entry.Common {}

public extension Entry.Table.Row {
    /// Style of a row of a table.
    @RawRepresentableOptions
    struct Style: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Row with its first cell indented, as in the rows beneath a heading.
        @Option("row-indent-first") public static var indentFirst: Self
    }
}
