//
//  Token.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

/// Alternative artwork for a token.
///
/// The artwork is the token of the content with the same ``name`` and ``source``. Homebrew may give it as the
/// ``token`` of a creature or as an image in ``tokenHref`` instead, and then need not name it.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct ArtItem: Codable, Equatable, Hashable, Sendable {
    /// Tag describing the artwork of a token.
    public enum TokenTag: String, Codable, Equatable, Hashable, Sendable {
        /// Token shows the creature from above.
        case topDown
    }

    /// Name of the artwork, which is also that of the content whose token is used when nothing else gives the image.
    public var name: String?

    /// Source book of the artwork, or of the content whose token is used.
    public var source: String?

    /// Page in the source book.
    public var page: Page?

    /// Token image creator.
    public var tokenCredit: String?

    /// Whether the token image is custom or otherwise unofficial.
    public var isTokenCustom: Bool?

    /// Tags describing the artwork of the token.
    public var tokenTags: Set<TokenTag>?

    // TODO: brew tokenUrl.

    /// Creature whose token image is used.
    ///
    /// For homebrew use only.
    public var token: CreatureToken?

    /// Token image, as a path or URL.
    ///
    /// For homebrew use only.
    public var tokenHref: MediaHref?

    /// Scale applied to token in Foundry.
    ///
    /// For homebrew use only.
    public var foundryTokenScale: Float?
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
