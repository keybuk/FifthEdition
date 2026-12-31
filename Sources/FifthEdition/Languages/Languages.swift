//
//  Languages.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import MemberwiseInit

/// Rules for languages and their scripts.
///
/// Rules for languages are parsed as ``Language/Rules`` and available through the ``languages`` property, and rules
/// for scripts as ``Script/Rules`` through the ``scripts`` property.
///
/// ## Parsing
/// The collection of rules for languages in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Languages.location {
///     let languagesData = try Data(contentsOf: sourceURL.appending(path: path))
///     let languages = try decoder.decode(Languages.self, from: languagesData, configuration: editions)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Languages: Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/languages.json"

    /// Collection of rules for languages.
    @Init(label: "_")
    public var languages: [Language.Rules]

    /// Collection of rules for scripts that languages are written in.
    public var scripts: [Script.Rules] = []

    /// Metadata.
    public var meta: Meta?
}

extension Languages: ExpressibleByArrayLiteral {
    /// Initialize ``languages`` from an array literal.
    public init(arrayLiteral elements: Language.Rules...) {
        self.init(elements)
    }
}

extension Languages: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.languages),
        .init(\.scripts),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
