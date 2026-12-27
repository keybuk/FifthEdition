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
        public var cults: CopyDecodingConfiguration<Cult> = .init()

        /// Boons from other files that copies may start from.
        public var boons: CopyDecodingConfiguration<Boon> = .init()
    }
}
