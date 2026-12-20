//
//  Token.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

/// Alternative artwork for a token, taken from the token of other content.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct ArtItem: Codable, Equatable, Hashable, Sendable {
    /// Tag describing the artwork of a token.
    public enum TokenTag: String, Codable, Equatable, Hashable, Sendable {
        /// Token shows the creature from above.
        case topDown
    }

    /// Name of the content whose token is used.
    public var name: String

    /// Source book of the content whose token is used.
    public var source: String

    /// Page in the source book.
    public var page: Page?

    /// Token image creator.
    public var tokenCredit: String?

    /// Whether the token image is custom or otherwise unofficial.
    public var isTokenCustom: Bool?

    /// Tags describing the artwork of the token.
    public var tokenTags: Set<TokenTag>?
}

/// Creature whose token image is used by another creature.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct CreatureToken: Codable, Equatable, Hashable, Sendable {
    /// Name of the creature whose token is used.
    public var name: String

    /// Source book of the creature whose token is used.
    public var source: String

    /// Page in the source book.
    public var page: Page?
}
