//
//  Entry+Link+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation

extension Entry.Link: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entry = try container.decode(String.self, forKey: .entry)
        href = try container.decode(Href.self, forKey: .href)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(entry, forKey: .entry)
        try container.encode(href, forKey: .href)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Link.Href: Codable {
    enum CodingKeys: String, CodingKey {
        case type
        case url
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if let url = try container.decodeIfPresent(URL.self, forKey: .url) {
            self = .external(url)
        } else {
            self = try .internal(Entry.Link.Internal(from: decoder))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .internal(value):
            try value.encode(to: encoder)
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("internal", forKey: .type)
        case let .external(url):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("external", forKey: .type)
            try container.encode(url, forKey: .url)
        }
    }
}

extension Entry.Link.Internal: Codable {
    enum CodingKeys: String, CodingKey {
        case path
        case hash
        case hashPreEncoded
        case subhashes
        case hover
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        path = try container.decode(String.self, forKey: .path)
        hash = try container.decodeIfPresent(String.self, forKey: .hash)
        hashPreEncoded = try container.decodeIfPresent(Bool.self, forKey: .hashPreEncoded)
        subhashes = try container.decodeIfPresent([Subhash].self, forKey: .subhashes) ?? []
        hover = try container.decodeIfPresent(Hover.self, forKey: .hover)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(path, forKey: .path)
        try container.encodeIfPresent(hash, forKey: .hash)
        try container.encodeIfPresent(hashPreEncoded, forKey: .hashPreEncoded)
        try container.encodeIfPresent(!subhashes.isEmpty ? subhashes : nil, forKey: .subhashes)
        try container.encodeIfPresent(hover, forKey: .hover)
    }
}

extension Entry.Link.Internal.Subhash: Codable {
    enum CodingKeys: String, CodingKey {
        case key
        case value
        case values
        case preEncoded
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        key = try container.decode(String.self, forKey: .key)
        if let value = try container.decodeIfPresent(String.self, forKey: .value) {
            values = [value]
        } else {
            values = try container.decode([String].self, forKey: .values)
        }
        preEncoded = try container.decodeIfPresent(Bool.self, forKey: .preEncoded)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(key, forKey: .key)
        try container.encode(values, forKey: .values)
        try container.encodeIfPresent(preEncoded, forKey: .preEncoded)
    }
}
