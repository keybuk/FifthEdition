//
//  Books.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 4/11/26.
//

import MemberwiseInit

/// Source books.
///
/// Each book is parsed as a ``Book`` and available through the ``books`` property
///
/// ## Parsing
/// The collection of books in the 5etools data can be obtained by parsing the file at ``location``. See <doc:Parsing>
/// for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Books.location {
///     let booksData = try Data(contentsOf: sourceURL.appending(path: path))
///     let books = try decoder.decode(Books.self, from: booksData)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public)
public struct Books: Codable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/books.json"

    /// Collection of source books.
    @Init(label: "_")
    public var books: [Book] = []
}

extension Books: ExpressibleByArrayLiteral {
    /// Initialize ``books`` from an array literal.
    public init(arrayLiteral elements: Book...) {
        self.init(elements)
    }
}

extension Books: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.books)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
