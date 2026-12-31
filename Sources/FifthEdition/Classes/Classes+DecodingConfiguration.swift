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
        public var classes: CopyDecodingConfiguration<CharacterClass>

        /// Subclasses from other files that copies may start from.
        public var subclasses: CopyDecodingConfiguration<Subclass>

        /// Class features from other files that copies may start from.
        public var classFeatures: CopyDecodingConfiguration<ClassFeature>

        /// Subclass features from other files that copies may start from.
        public var subclassFeatures: CopyDecodingConfiguration<SubclassFeature>
    }
}

public extension Classes.DecodingConfiguration {
    /// Creates a configuration that holds no parents.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    init(editions: SourceEditions) {
        self.init(
            classes: CopyDecodingConfiguration(editions: editions),
            subclasses: CopyDecodingConfiguration(editions: editions),
            classFeatures: CopyDecodingConfiguration(editions: editions),
            subclassFeatures: CopyDecodingConfiguration(editions: editions),
        )
    }
}
