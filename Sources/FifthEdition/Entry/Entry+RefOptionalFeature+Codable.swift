//
//  Entry+RefOptionalFeature+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension Entry.RefOptionalFeature: Codable {
    enum CodingKeys: String, CodingKey {
        case optionalFeature = "optionalfeature"
        case name
        case preserve
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        optionalFeature = try container.decode(
            UID.self,
            forKey: .optionalFeature,
            configuration: .defaultSource("PHB"),
        )
        name = try container.decodeIfPresent(String.self, forKey: .name)
        preserve = try container.decodeIfPresent(Preserve.self, forKey: .preserve)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(optionalFeature, forKey: .optionalFeature)
        try container.encodeIfPresent(name, forKey: .name)
        try container.encodeIfPresent(preserve, forKey: .preserve)
    }
}
