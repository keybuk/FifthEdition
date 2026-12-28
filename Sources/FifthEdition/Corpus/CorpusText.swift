//
//  CorpusText.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

/// Text of a book or adventure, which the data keeps apart from the other information about it.
struct CorpusText: Codable, Equatable, Hashable, Sendable {
    enum CodingKeys: String, CodingKey {
        case id
        case source
        case entries = "data"
    }

    /// Identifier of the book or adventure.
    var id: String

    /// Source identifier of the book or adventure.
    var source: String

    /// Entries of the text, one for each item in the table of contents.
    var entries: [Entry]
}
