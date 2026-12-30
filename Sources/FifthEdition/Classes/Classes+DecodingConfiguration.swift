//
//  Classes+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import MemberwiseInit

public extension Classes {
    /// Configuration for decoding classes, subclasses, and the features of both, that may be copies of those in
    /// another file.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Classes from other files that copies may start from.
        public var classes: CopyDecodingConfiguration<CharacterClass> = .init()

        /// Subclasses from other files that copies may start from.
        public var subclasses: CopyDecodingConfiguration<Subclass> = .init()

        /// Class features from other files that copies may start from.
        public var classFeatures: CopyDecodingConfiguration<ClassFeature> = .init()

        /// Subclass features from other files that copies may start from.
        public var subclassFeatures: CopyDecodingConfiguration<SubclassFeature> = .init()
    }
}
