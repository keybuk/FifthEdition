//
//  Items+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Items {
    /// Items from other files that may be copied, for decoding ``Items``.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Items that may be copied, by their identifiers.
        public var items: CopyDecodingConfiguration<Item> = .init()

        /// Groups of items that may be copied, by their identifiers.
        public var groups: CopyDecodingConfiguration<Item> = .init()
    }
}
