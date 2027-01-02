//
//  Recipes.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Recipes for the dishes and drinks of the D&D worlds.
///
/// Each is parsed as a ``Recipe`` and available through the ``recipes`` property. The lore and images of recipes
/// are in the ``fluff`` property.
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
/// The fluff is in another file, at ``fluffLocation``, which also decodes to this container.
///
/// ## Copies
/// A recipe may be a ``Copy`` of another, its parent, and so may fluff. Decoding with a ``DecodingConfiguration``
/// resolves every copy, or throws ``UnresolvedCopiesError`` when neither the file nor the configuration holds its
/// parent. No copy in the 5etools data has a parent in another file, so an empty configuration is enough. See
/// <doc:Parsing#Resolving-Copies> for more.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Recipes: Encodable, Equatable, Hashable, Sendable {
    /// Collection of recipes.
    public var recipes: [Recipe] = []

    /// Lore about recipes, and images of them.
    public var fluff: [Fluff<Recipe>] = []

    /// Metadata.
    public var meta: Meta?
}

extension Recipes: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.recipes, location: location),
        .init(\.fluff, location: fluffLocation),
    ]

    /// Where the data file of the ``fluff`` is found.
    public static let fluffLocation: ContentLocation = .shared(path: "data/fluff-recipes.json")

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: "data/recipes.json")
}

extension Recipes: CopyableContentContainer {
    /// Returns a configuration that holds no parents or templates.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    /// - Returns: The configuration.
    public static func emptyConfiguration(editions: SourceEditions) -> DecodingConfiguration {
        DecodingConfiguration(editions: editions)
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
        to configuration: inout DecodingConfiguration,
    ) {
        switch entity {
        case .recipe: configuration.recipes.addParents(contents)
        case .recipeFluff: configuration.fluff.addParents(contents)
        default: break
        }
    }
}
