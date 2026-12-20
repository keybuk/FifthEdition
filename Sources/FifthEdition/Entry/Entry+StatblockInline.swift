//
//  Entry+StatblockInline.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Inline statblock, with the data embedded.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct StatblockInline: Equatable, Hashable, Sendable {
        /// Embedded statblock data.
        public enum Content: Equatable, Hashable, Sendable {
            /// Creature statblock (`statblockType` of `monster`).
            case creature(Creature)

            // TODO: other statblock types, such as `spell`, `item` and `object`.

            /// Statblock of any other type, with its data ignored.
            case other(String)

            /// Value of `statblockType` for the content.
            public var statblockType: String {
                switch self {
                case .creature: "monster"
                case let .other(type): type
                }
            }
        }

        /// Embedded statblock data.
        @Init(label: "_")
        public var statblock: Content

        /// Sources the statblock depends on.
        public var dependencies: [String] = []

        /// Rendering style.
        public var style: String?

        /// Whether the statblock is collapsed by default.
        public var collapsed: Bool?
    }
}
