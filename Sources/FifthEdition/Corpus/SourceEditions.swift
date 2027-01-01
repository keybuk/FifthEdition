//
//  SourceEditions.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

/// Edition of the rules that each source is for.
///
/// Content rarely says which edition it is for, but its source does, because every book published before the 2024
/// Player's Handbook is for the ``Edition/legacy`` rules.
///
/// ```swift
/// let editions = SourceEditions(books: books, adventures: adventures)
/// editions["VGM"]  // .legacy
/// editions["XMM"]  // .modern
/// editions["HB"]   // nil
/// ```
public struct SourceEditions: Equatable, Hashable, Sendable {
    /// Edition of any source that isn't in ``editions``, or `nil` when theirs isn't known.
    private var defaultEdition: Edition?

    /// Editions by source identifier.
    private var editions: [String: Edition]

    /// Creates a collection of editions.
    /// - Parameter editions: Editions by source identifier.
    public init(_ editions: [String: Edition]) {
        self.editions = editions
    }

    /// Creates a collection of the editions of books and adventures, and of every source in ``UnlistedSources``.
    /// - Parameters:
    ///   - books: Books to include.
    ///   - adventures: Adventures to include.
    public init(books: Books, adventures: Adventures) {
        editions = UnlistedSources().unlistedSource.reduce(into: [:]) { $0[$1.source] = $1.edition }
        editions = books.books.reduce(into: editions) { $0[$1.source] = $1.edition }
        editions = adventures.adventures.reduce(into: editions) { $0[$1.source] = $1.edition }
    }

    /// Creates a collection in which every source is for the same edition.
    /// - Parameter defaultEdition: Edition of every source.
    init(default defaultEdition: Edition) {
        self.defaultEdition = defaultEdition
        editions = [:]
    }

    /// Edition of the rules that a source is for, or `nil` when it isn't known.
    /// - Parameter source: Source identifier.
    public subscript(source: String) -> Edition? {
        get { editions[source] ?? defaultEdition }
        set { editions[source] = newValue }
    }
}

extension SourceEditions: ExpressibleByDictionaryLiteral {
    /// Initialize editions by source identifier from a dictionary literal.
    public init(dictionaryLiteral elements: (String, Edition)...) {
        self.init(Dictionary(elements) { _, last in last })
    }
}
