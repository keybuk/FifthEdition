//
//  Languages+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

extension Languages: Codable {
    enum CodingKeys: String, CodingKey {
        case meta = "_meta"
        case language
        case script = "languageScript"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
        language = try container.decode([Language.Rules].self, forKey: .language)
        script = try container.decodeIfPresent([Script.Rules].self, forKey: .script) ?? []
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(meta, forKey: .meta)
        try container.encode(language, forKey: .language)
        try container.encodeIfPresent(!script.isEmpty ? script : nil, forKey: .script)
    }
}
