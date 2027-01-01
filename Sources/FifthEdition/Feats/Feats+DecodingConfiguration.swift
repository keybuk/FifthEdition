//
//  Feats+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 01/01/27.
//

import MemberwiseInit

public extension Feats {
    /// Configuration for decoding feats, and fluff about them, that may be copies of those in another file.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Feats from other files that copies may start from.
        public var feats: CopyDecodingConfiguration<Feat>

        /// Fluff from other files that copies may start from.
        ///
        /// Fluff has no edition, so this doesn't need the edition of any source.
        public var fluff: CopyDecodingConfiguration<Fluff<Feat>> = .init(editions: [:])
    }
}

public extension Feats.DecodingConfiguration {
    /// Creates a configuration that holds no parents.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    init(editions: SourceEditions) {
        self.init(feats: CopyDecodingConfiguration(editions: editions))
    }
}
