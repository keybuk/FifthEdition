//
//  Token+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//
//  Derived from schema/site/util-token.json
//  Version: 1.0.3

extension ArtItem: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case page
        case tokenCredit
        case isTokenCustom = "tokenCustom"
        case tokenTags
        case token
        case tokenUrl
        case tokenHref
        case foundryTokenScale
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decodeIfPresent(String.self, forKey: .name)
        source = try container.decodeIfPresent(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        tokenCredit = try container.decodeIfPresent(String.self, forKey: .tokenCredit)
        isTokenCustom = try container.decodeIfPresent(Bool.self, forKey: .isTokenCustom)
        tokenTags = try container.decodeIfPresent(Set<TokenTag>.self, forKey: .tokenTags)
        token = try container.decodeIfPresent(CreatureToken.self, forKey: .token)
        tokenHref = try container.decodeTokenHrefIfPresent(forKey: .tokenHref, orURLForKey: .tokenUrl)
        foundryTokenScale = try container.decodeIfPresent(Float.self, forKey: .foundryTokenScale)

        // {"name": "Goblin", "source": "MM"}, {"token": {"name": "Goblin", "source": "MM"}} or {"tokenHref": {...}}.
        guard token != nil || tokenHref != nil || (name != nil && source != nil) else {
            throw DecodingError.dataCorrupted(DecodingError.Context(
                codingPath: container.codingPath,
                debugDescription: "Artwork without an image",
            ))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(name, forKey: .name)
        try container.encodeIfPresent(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(tokenCredit, forKey: .tokenCredit)
        try container.encodeIfPresent(isTokenCustom, forKey: .isTokenCustom)
        try container.encodeIfPresent(tokenTags, forKey: .tokenTags)
        try container.encodeIfPresent(token, forKey: .token)
        try container.encodeIfPresent(tokenHref, forKey: .tokenHref)
        try container.encodeIfPresent(foundryTokenScale, forKey: .foundryTokenScale)
    }
}
