//
//  Objects+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import MemberwiseInit

public extension Objects {
    /// Configuration for decoding objects, and fluff about them, that may be copies of those in another file.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Objects from other files that copies may start from.
        public var objects: CopyDecodingConfiguration<Object>

        /// Fluff from other files that copies may start from.
        ///
        /// Fluff has no edition, so this doesn't need the edition of any source.
        public var fluff: CopyDecodingConfiguration<Fluff<Object>> = .init(editions: [:])
    }
}

public extension Objects.DecodingConfiguration {
    /// Creates a configuration that holds no parents.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    init(editions: SourceEditions) {
        self.init(objects: CopyDecodingConfiguration(editions: editions))
    }
}
