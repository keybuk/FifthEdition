//
//  Entry+Link.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation
import MemberwiseInit

public extension Entry {
    /// Hyperlink.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Link: Equatable, Hashable, Sendable {
        /// Link target.
        public enum Href: Equatable, Hashable, Sendable {
            /// Link to a page within 5etools.
            case `internal`(Internal)

            /// External URL.
            case external(URL)
        }

        /// Link to a page within 5etools.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct Internal: Equatable, Hashable, Sendable {
            /// Additional key-value pair appended to the hash.
            @MemberwiseInit(.public, optionalsDefaultNil: true)
            public struct Subhash: Equatable, Hashable, Sendable {
                /// Subhash key.
                public var key: String

                /// Subhash values.
                public var values: [String]

                /// Whether the values are already URL-encoded.
                public var preEncoded: Bool?
            }

            /// Hover information for the link.
            @MemberwiseInit(.public, optionalsDefaultNil: true)
            public struct Hover: Codable, Equatable, Hashable, Sendable {
                /// Page of the hover target.
                public var page: Page

                /// Source of the hover target.
                public var source: String

                /// Hash overriding the link's hash for hover handlers.
                public var hash: String?

                /// Whether the hash is already URL-encoded.
                public var hashPreEncoded: Bool?
            }

            /// Path of the page.
            public var path: String

            /// Hash within the page.
            public var hash: String?

            /// Whether the hash is already URL-encoded.
            public var hashPreEncoded: Bool?

            /// Additional key-value pairs appended to the hash.
            public var subhashes: [Subhash] = []

            /// Hover information for the link.
            public var hover: Hover?
        }

        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Link text, which may contain inline markup, see <doc:Markup>.
        public var entry: String

        /// Link target.
        public var href: Href
    }
}

extension Entry.Link: Entry.Common {}
