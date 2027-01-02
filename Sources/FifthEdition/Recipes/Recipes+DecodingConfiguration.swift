//
//  Recipes+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 01/02/27.
//

import MemberwiseInit

public extension Recipes {
    /// Configuration for decoding recipes, and fluff about them, that may be copies of those in another file.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Recipes from other files that copies may start from.
        public var recipes: CopyDecodingConfiguration<Recipe>

        /// Fluff from other files that copies may start from.
        ///
        /// Fluff has no edition, so this doesn't need the edition of any source.
        public var fluff: CopyDecodingConfiguration<Fluff<Recipe>> = .init(editions: [:])
    }
}

public extension Recipes.DecodingConfiguration {
    /// Creates a configuration that holds no parents.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    init(editions: SourceEditions) {
        self.init(recipes: CopyDecodingConfiguration(editions: editions))
    }
}
