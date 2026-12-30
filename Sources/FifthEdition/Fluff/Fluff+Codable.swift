//
//  Fluff+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import Foundation

extension Fluff: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case shortName
        case preservesName = "preserveName"
        case source
        case className
        case classSource
        case images
        case entries
        case copy = "_copy"

        /// Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        shortName = try container.decodeIfPresent(String.self, forKey: .shortName)
        preservesName = try container.decodeIfPresent(Bool.self, forKey: .preservesName) ?? false
        source = try container.decode(String.self, forKey: .source)
        parent = if let className = try container.decodeIfPresent(String.self, forKey: .className) {
            try UID(className, source: container.decode(String.self, forKey: .classSource))
        } else {
            nil
        }
        // A copy writes null for images to have none of those of its parent.
        images = try container.decodeIfPresent([Entry.Image].self, forKey: .images) ?? []
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        copyOf = try container.decodeIfPresent(FluffIdentifier.self, forKey: .copyOf)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(shortName, forKey: .shortName)
        try container.encodeIfPresent(preservesName ? true : nil, forKey: .preservesName)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(parent?.name, forKey: .className)
        try container.encodeIfPresent(parent?.source, forKey: .classSource)
        try container.encodeIfPresent(!images.isEmpty ? images.map(Entry.image) : nil, forKey: .images)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeIfPresent(copyOf, forKey: .copyOf)
    }
}
