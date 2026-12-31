//
//  Recipes.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Recipes for the dishes and drinks of the D&D worlds.
///
/// Each is parsed as a ``Recipe`` and available through the ``recipes`` property.
///
/// ## Parsing
/// The collection of recipes in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Recipes.location {
///     let recipesData = try Data(contentsOf: sourceURL.appending(path: path))
///     let recipes = try decoder.decode(
///         Recipes.self,
///         from: recipesData,
///         configuration: Recipes.emptyConfiguration(editions: editions),
///     )
///
///     // ...
/// }
/// ```
///
/// ## Copies
/// A recipe may be a ``Copy`` of another, its parent. Decoding with a ``CopyDecodingConfiguration`` resolves every
/// copy, or throws ``UnresolvedCopiesError`` when neither the file nor the configuration holds its parent. Nothing in
/// the 5etools data is a copy, so an empty configuration is enough. Decoding without one leaves out any copy whose
/// parent is not in the file. See <doc:Parsing#Resolving-Copies> for more.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Recipes: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/recipes.json"

    /// Collection of recipes.
    public var recipes: [Recipe]

    /// Metadata.
    public var meta: Meta?
}

extension Recipes: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.recipes),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}

extension Recipes: CopyableContentContainer {
    /// Returns a configuration that holds no parents or templates.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    /// - Returns: The configuration.
    public static func emptyConfiguration(editions: SourceEditions) -> CopyDecodingConfiguration<Recipe> {
        CopyDecodingConfiguration<Recipe>(editions: editions)
    }

    /// Adds content to the parents that a configuration holds.
    ///
    /// The configuration keeps any parent that it already holds with the same identity. Content of a kind that the
    /// container doesn't hold is ignored.
    ///
    /// - Parameters:
    ///   - contents: Content that copies may start from.
    ///   - entity: Kind of the content, as given by one of the ``collections``.
    ///   - configuration: Configuration to add to.
    public static func addParents(
        _ contents: [any CodableContent],
        of entity: Entity,
        to configuration: inout CopyDecodingConfiguration<Recipe>,
    ) {
        guard entity == .recipe else { return }
        configuration.addParents(contents)
    }
}
