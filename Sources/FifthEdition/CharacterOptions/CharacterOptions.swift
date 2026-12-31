//
//  CharacterOptions.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Options for creating characters.
///
/// Each option is parsed as a ``CharacterOption`` and available through the ``characterOptions`` property.
///
/// ## Parsing
/// The collection of character options in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = CharacterOptions.location {
///     let characterOptionsData = try Data(contentsOf: sourceURL.appending(path: path))
///     let characterOptions = try decoder.decode(CharacterOptions.self, from: characterOptionsData, configuration:
/// editions)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct CharacterOptions: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/charcreationoptions.json"

    /// Collection of character options.
    @Init(label: "_")
    public var characterOptions: [CharacterOption]

    /// Metadata.
    public var meta: Meta?
}

extension CharacterOptions: ExpressibleByArrayLiteral {
    /// Initialize ``characterOptions`` from an array literal.
    public init(arrayLiteral elements: CharacterOption...) {
        self.init(elements)
    }
}

extension CharacterOptions: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.characterOptions)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}
