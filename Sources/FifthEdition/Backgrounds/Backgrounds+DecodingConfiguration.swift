//
//  Backgrounds+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 01/01/27.
//

import MemberwiseInit

public extension Backgrounds {
    /// Configuration for decoding backgrounds, and fluff about them, that may be copies of those in another file.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Backgrounds from other files that copies may start from.
        public var backgrounds: CopyDecodingConfiguration<Background>

        /// Fluff from other files that copies may start from.
        ///
        /// Fluff has no edition, so this doesn't need the edition of any source.
        public var fluff: CopyDecodingConfiguration<Fluff<Background>> = .init(editions: [:])
    }
}

public extension Backgrounds.DecodingConfiguration {
    /// Creates a configuration that holds no parents.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    init(editions: SourceEditions) {
        self.init(backgrounds: CopyDecodingConfiguration(editions: editions))
    }
}
