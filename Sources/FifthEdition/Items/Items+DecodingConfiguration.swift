//
//  Items+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Items {
    /// Items, and fluff about them, from other files that may be copied, for decoding ``Items``.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Items that may be copied, by their identifiers.
        public var items: CopyDecodingConfiguration<Item>

        /// Groups of items that may be copied, by their identifiers.
        public var groups: CopyDecodingConfiguration<Item>

        /// Fluff that may be copied, by its identifiers.
        ///
        /// Fluff has no edition, so this doesn't need the edition of any source.
        public var fluff: CopyDecodingConfiguration<Fluff<Item>> = .init(editions: [:])
    }
}

public extension Items.DecodingConfiguration {
    /// Creates a configuration that holds no parents.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    init(editions: SourceEditions) {
        self.init(
            items: CopyDecodingConfiguration(editions: editions),
            groups: CopyDecodingConfiguration(editions: editions),
        )
    }
}
