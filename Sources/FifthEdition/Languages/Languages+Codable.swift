//
//  Languages+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Foundation

extension Languages: Encodable {
    enum CodingKeys: String, CodingKey {
        case meta = "_meta"
        case languages = "language"
        case scripts = "languageScript"
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(meta, forKey: .meta)
        try container.encode(languages, forKey: .languages)
        try container.encodeIfPresent(!scripts.isEmpty ? scripts : nil, forKey: .scripts)
    }
}

extension Languages: DecodableWithConfiguration {
    /// Decodes the container, giving its content the edition of its source.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Edition of each source, for the content that doesn't say which it is for.
    /// - Throws: `DecodingError` when the data is not valid.
    public init(from decoder: any Decoder, configuration: SourceEditions) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
        languages = try container.decodeContents(Language.Rules.self, forKey: .languages, editions: configuration)
        scripts = try container.decodeContentsIfPresent(Script.Rules.self, forKey: .scripts, editions: configuration)
    }
}
