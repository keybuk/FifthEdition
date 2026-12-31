//
//  CultsAndBoons+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

public extension CultsAndBoons {
    /// Configuration for decoding cults and boons that may be copies of those in another file.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Cults from other files that copies may start from.
        public var cults: CopyDecodingConfiguration<Cult>

        /// Boons from other files that copies may start from.
        public var boons: CopyDecodingConfiguration<Boon>
    }
}

public extension CultsAndBoons.DecodingConfiguration {
    /// Creates a configuration that holds no parents.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    init(editions: SourceEditions) {
        self.init(
            cults: CopyDecodingConfiguration(editions: editions),
            boons: CopyDecodingConfiguration(editions: editions),
        )
    }
}
