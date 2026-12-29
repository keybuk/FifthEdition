//
//  Script+Rules.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

import MemberwiseInit

public extension Script {
    /// Rules for a script that languages are written in, as published in a source book.
    ///
    /// ## Parsing
    /// The collection of rules for scripts in the 5etools data is obtained by parsing ``Languages`` and iterating the
    /// ``Languages/scripts`` collection.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Rules: Codable, Equatable, Hashable, Sendable {
        // MARK: Name

        /// Name of the script.
        public var name: String

        // MARK: Source

        /// Source identifier these rules come from.
        public var source: String

        // MARK: Stats

        /// Paths or URLs of fonts for the script.
        public var fonts: [String]
    }
}

extension Script.Rules: CodableContent {
    /// Kind of content that this is.
    public static let entity: Entity = .script
}
