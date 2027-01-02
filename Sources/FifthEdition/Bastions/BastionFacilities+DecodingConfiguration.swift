//
//  BastionFacilities+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 01/02/27.
//

import MemberwiseInit

public extension BastionFacilities {
    /// Configuration for decoding facilities, and fluff about them, that may be copies of those in another file.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Facilities from other files that copies may start from.
        public var facilities: CopyDecodingConfiguration<BastionFacility>

        /// Fluff from other files that copies may start from.
        ///
        /// Fluff has no edition, so this doesn't need the edition of any source.
        public var fluff: CopyDecodingConfiguration<Fluff<BastionFacility>> = .init(editions: [:])
    }
}

public extension BastionFacilities.DecodingConfiguration {
    /// Creates a configuration that holds no parents.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    init(editions: SourceEditions) {
        self.init(facilities: CopyDecodingConfiguration(editions: editions))
    }
}
