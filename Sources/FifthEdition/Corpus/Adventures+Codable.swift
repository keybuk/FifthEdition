//
//  Adventures+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation

extension Adventures: Codable {
    enum CodingKeys: String, CodingKey {
        case adventures = "adventure"
        case entries = "adventureData"
    }

    public init(from decoder: any Decoder) throws {
        try self.init(from: decoder, configuration: [])
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(adventures, forKey: .adventures)
        try container.encodeText(of: adventures, forKey: .entries)
    }
}

extension Adventures: DecodableWithConfiguration {
    /// Adventures that the text in another file is of.
    public typealias DecodingConfiguration = Adventures

    /// Decodes a collection of adventures, or the text of adventures from the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Adventures from another file, that the text may be of.
    /// - Throws: `DecodingError` when the data is not valid, or has text for an adventure that is in neither.
    public init(from decoder: any Decoder, configuration: DecodingConfiguration) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // A file with the text of adventures needn't have the adventures themselves.
        let adventures = if container.contains(.entries) {
            try container.decodeIfPresent([Adventure].self, forKey: .adventures) ?? []
        } else {
            try container.decode([Adventure].self, forKey: .adventures)
        }
        self.adventures = try container.decodeText(forKey: .entries, of: adventures, or: configuration.adventures)
    }
}
