//
//  Token.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

@MemberwiseInit(.public, _optionalsDefaultNil: true)
public struct ArtItem: Codable, Equatable, Hashable, Sendable {
    public enum TokenTag: String, Codable, Equatable, Hashable, Sendable {
        case topDown
    }

    public var name: String
    public var source: String
    public var page: Page?
    public var tokenCredit: String?
    public var isTokenCustom: Bool?
    public var tokenTags: Set<TokenTag>?
}

@MemberwiseInit(.public, _optionalsDefaultNil: true)
public struct CreatureToken: Codable, Equatable, Hashable, Sendable {
    public var name: String
    public var source: String
    public var page: Page?
}
