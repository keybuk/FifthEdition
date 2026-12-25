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
    ///
    /// Setting either property changes only its own word, and keeps the others as they are written:
    ///
    /// ```swift
    /// var style: Entry.Table.ColumnStyle = "col-3 text-center no-wrap"
    /// style.width = 0.5
    /// style.textAlignment = nil
    /// // style.rawValue is "col-6 no-wrap"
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
        get { words.lazy.compactMap(TextAlignment.init(word:)).first }
        set { replaceWords(with: newValue?.word) { TextAlignment(word: $0) != nil } }
    }

    /// Share of the width of the table taken by the column, from 0 to 1, or `nil` when the style doesn't give one.
    ///
    /// A new width is rounded to a tenth of a twelfth of the table, which is as fine as the style can give.
    var width: Double? {
        get { words.lazy.compactMap(Self.width(word:)).first }
        set {
            let word: String? = if let newValue {
                Self.word(width: newValue)
            } else {
                nil
            }
            replaceWords(with: word) { Self.width(word: $0) != nil }
        }
    }
}

private extension Entry.Table.ColumnStyle {
    /// Words of the style.
    var words: [Substring] {
        rawValue.split(separator: " ")
    }

    /// Replaces the words that give one part of the style.
    /// - Parameters:
    ///   - word: Word to put in place of the first of them, or at the end when there are none; or `nil` to only remove
    ///     them.
    ///   - isReplaced: Returns whether a word is one of those to replace.
    mutating func replaceWords(with word: String?, where isReplaced: (Substring) -> Bool) {
        var words = words
        let index = words.firstIndex(where: isReplaced) ?? words.endIndex
        words.removeAll(where: isReplaced)
        if let word {
            words.insert(Substring(word), at: index)
        }
        rawValue = words.joined(separator: " ")
    }

    /// Returns the width that a word gives.
    /// - Parameter word: Word of the style.
    /// - Returns: Share of the width of the table, or `nil` when the word doesn't give one.
    static func width(word: Substring) -> Double? {
        // `col-1-7` is 1.7 twelfths.
        guard word.hasPrefix("col-"),
              let twelfths = Double(word.dropFirst(4).replacing("-", with: ".")),
              twelfths > 0, twelfths <= 12
        else { return nil }
        return twelfths / 12
    }

    /// Returns the word that gives a width.
    /// - Parameter width: Share of the width of the table.
    /// - Returns: Word of the style.
    static func word(width: Double) -> String {
        // `col-1-7` is 1.7 twelfths.
        let tenths = Int(min(max(width * 120, 1), 120).rounded())
        return if tenths.isMultiple(of: 10) { "col-\(tenths / 10)" } else { "col-\(tenths / 10)-\(tenths % 10)" }
    }
}

private extension Entry.Table.ColumnStyle.TextAlignment {
    /// Creates the alignment that a word of a style gives.
    /// - Parameter word: Word of the style.
    /// - Returns: `nil` when the word doesn't give an alignment.
    init?(word: Substring) {
        switch word {
        case "text-center": self = .center
        case "text-left": self = .leading
        case "text-right": self = .trailing
        default: return nil
        }
    }

    /// Word of a style that gives the alignment.
    var word: String {
        switch self {
        case .center: "text-center"
        case .leading: "text-left"
        case .trailing: "text-right"
        }
    }
}
