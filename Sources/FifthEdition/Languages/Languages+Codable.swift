//
//  Languages+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

extension Languages: Codable {
    enum CodingKeys: String, CodingKey {
        case meta = "_meta"
        case languages = "language"
        case scripts = "languageScript"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
        languages = try container.decode([Language.Rules].self, forKey: .languages)
        scripts = try container.decodeIfPresent([Script.Rules].self, forKey: .scripts) ?? []
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(meta, forKey: .meta)
        try container.encode(languages, forKey: .languages)
        try container.encodeIfPresent(!scripts.isEmpty ? scripts : nil, forKey: .scripts)
    }
}
