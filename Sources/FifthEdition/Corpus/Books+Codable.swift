//
//  Books+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation

extension Books: Codable {
    enum CodingKeys: String, CodingKey {
        case books = "book"
        case entries = "bookData"
    }

    public init(from decoder: any Decoder) throws {
        try self.init(from: decoder, configuration: [])
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(books, forKey: .books)
        try container.encodeText(of: books, forKey: .entries)
    }
}

extension Books: DecodableWithConfiguration {
    /// Books that the text in another file is of.
    public typealias DecodingConfiguration = Books

    /// Decodes a collection of books, or the text of books from the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Books from another file, that the text may be of.
    /// - Throws: `DecodingError` when the data is not valid, or has text for a book that is in neither.
    public init(from decoder: any Decoder, configuration: DecodingConfiguration) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // A file with the text of books needn't have the books themselves.
        let books = if container.contains(.entries) {
            try container.decodeIfPresent([Book].self, forKey: .books) ?? []
        } else {
            try container.decode([Book].self, forKey: .books)
        }
        self.books = try container.decodeText(forKey: .entries, of: books, or: configuration.books)
    }
}
