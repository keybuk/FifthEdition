//
//  Entry+StatblockInline.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Inline statblock, with its content embedded.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct StatblockInline: Equatable, Hashable, Sendable {
        /// Content of the statblock.
        public enum Content: Equatable, Hashable, Sendable {
            /// Creature statblock.
            case creature(Creature)

            // TODO: other statblock types, such as `spell`, `item` and `object`.

            /// Statblock of any other type, holding only the name of the type.
            case other(String)

            /// Name of the type of content.
            public var statblockType: String {
                switch self {
                case .creature: "monster"
                case let .other(type): type
                }
            }
        }

        /// Content of the statblock.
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
