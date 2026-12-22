//
//  UID+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension UID: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
    }
}
