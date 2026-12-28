//
//  Recipes+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

extension Recipes {
    enum CodingKeys: String, CodingKey {
        case recipes = "recipe"
        case meta = "_meta"
    }
}

extension Recipes: CopyDecodableContainer {
    /// Content from other files that may be copied.
    public typealias DecodingConfiguration = CopyDecodingConfiguration<Recipe>

    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied, or `nil` to leave out the copies whose parents
    ///     aren't in the container.
    /// - Throws: ``UnresolvedCopiesError`` when `configuration` is not `nil` and lacks a parent, and `DecodingError`
    ///   when the data is not valid, or a copy leads back to itself.
    init(from decoder: any Decoder, resolvingWith configuration: CopyDecodingConfiguration<Recipe>?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        recipes = try container.decodeCopies(Recipe.self, forKey: .recipes, configuration: configuration)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
