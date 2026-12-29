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
///
/// The text of each book is in a file of its own, at ``entriesPath(for:)``. Decode that file with the books already
/// parsed as the configuration, for a collection of the one book with its ``Book/entries``:
///
/// ```swift
/// let entriesURL = sourceURL.appending(path: Books.entriesPath(for: book))
/// let entriesData = try Data(contentsOf: entriesURL)
/// let booksWithEntries = try decoder.decode(Books.self, from: entriesData, configuration: books)
/// ```
@MemberwiseInit(.public)
public struct Books: Equatable, Hashable, Sendable {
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

extension Books: PublishedCorpusContainer {
    /// Returns the relative path, within the 5etools source archive, of the data file with the text of a book.
    /// - Parameter book: Book to find the text of.
    /// - Returns: The path, whether or not there is such a file.
    public static func entriesPath(for book: Book) -> String {
        // Lowercasing of identifier not localized.
        "data/book/book-\(book.id.lowercased()).json"
    }
}
