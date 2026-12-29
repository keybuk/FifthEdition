//
//  Entry+RefFeat+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension Entry.RefFeat: Codable {
    enum CodingKeys: String, CodingKey {
        case feat
        case name
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        feat = try container.decode(UID.self, forKey: .feat, configuration: .defaultSource("PHB"))
        name = try container.decodeIfPresent(String.self, forKey: .name)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(feat, forKey: .feat)
        try container.encodeIfPresent(name, forKey: .name)
    }
}
