//
//  Entry+Table+ColumnStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

public extension Entry.Table {
    /// Style of a column of a table.
    ///
    /// ## Format
    /// The style is a list of words separated by spaces, in any order:
    ///
    /// - `col-` and a number gives the width of the column in twelfths of the width of the table. A second number adds
    ///   tenths, so `col-6` is half of the table, and `col-1-5` is an eighth.
    /// - `text-left`, `text-center`, and `text-right` give the alignment of text in the column.
    ///
    /// Any other word is ignored, but kept in the ``rawValue``.
    ///
    /// ```swift
    /// let style: Entry.Table.ColumnStyle = "col-3 text-center"
    /// style.width // 0.25
    /// style.textAlignment // .center
    /// ```
    struct ColumnStyle: Equatable, Hashable, RawRepresentable, Sendable {
        /// Words of the style.
        public var rawValue: String

        /// Creates a style from its words.
        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        /// Creates a style from its words.
        public init(_ rawValue: String) {
            self.init(rawValue: rawValue)
        }
    }
}

extension Entry.Table.ColumnStyle: ExpressibleByStringLiteral {
    /// Initialize from a string literal of the words of the style.
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

public extension Entry.Table.ColumnStyle {
    /// Alignment of text in a column.
    enum TextAlignment: Equatable, Hashable, Sendable {
        /// Text is centered in the column.
        case center

        /// Text is aligned with the leading edge of the column.
        case leading

        /// Text is aligned with the trailing edge of the column.
        case trailing
    }
}

public extension Entry.Table.ColumnStyle {
    /// Alignment of text in the column, or `nil` when the style doesn't give one.
    var textAlignment: TextAlignment? {
        words.lazy.compactMap { word -> TextAlignment? in
            switch word {
            case "text-center": .center
            case "text-left": .leading
            case "text-right": .trailing
            default: nil
            }
        }.first
    }

    /// Share of the width of the table taken by the column, from 0 to 1, or `nil` when the style doesn't give one.
    var width: Double? {
        words.lazy.compactMap { word -> Double? in
            // `col-1-7` is 1.7 twelfths.
            guard word.hasPrefix("col-"),
                  let twelfths = Double(word.dropFirst(4).replacing("-", with: ".")),
                  twelfths > 0, twelfths <= 12
            else { return nil }
            return twelfths / 12
        }.first
    }

    /// Words of the style.
    private var words: [Substring] {
        rawValue.split(separator: " ")
    }
}
