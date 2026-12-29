//
//  PublishedCorpusContainer.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

/// Container of source books or adventures, the text of each of which is in a data file of its own.
///
/// Decode that file with the container already decoded as the configuration, for a container of the one book or
/// adventure with its ``PublishedCorpus/entries``. The same code does this for ``Books`` and ``Adventures``:
///
/// ```swift
/// func containersWithText<Container: PublishedCorpusContainer>(of container: Container) throws -> [Container] {
///     let corpora = Container.collections.flatMap { $0.content(of: container) }.compactMap { $0 as? Container.Corpus }
///     return try corpora.map { corpus in
///         let url = sourceURL.appending(path: Container.entriesPath(for: corpus))
///         return try decoder.decode(Container.self, from: Data(contentsOf: url), configuration: container)
///     }
/// }
/// ```
///
/// ``Homebrew`` has the text of its books and adventures in the same file, so doesn't conform. See
/// <doc:Parsing#Reading-Books-and-Adventures> for more.
public protocol PublishedCorpusContainer: ContentContainer, DecodableWithConfiguration
    where DecodingConfiguration == Self
{
    /// Type of the books or adventures in the container.
    associatedtype Corpus: PublishedCorpus

    /// Returns the relative path, within the 5etools source archive, of the data file with the text of a book or
    /// adventure.
    /// - Parameter corpus: Book or adventure to find the text of.
    /// - Returns: The path, whether or not there is such a file.
    static func entriesPath(for corpus: Corpus) -> String
}
