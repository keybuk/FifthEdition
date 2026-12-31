//
//  Subspecies+Identifier+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

extension Subspecies.Identifier: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case speciesName = "raceName"
        case speciesSource = "raceSource"
    }

    public init(from decoder: any Decoder) throws {
        // "Hill|Dwarf|PHB|PHB"
        if let string = try? decoder.singleValueContainer().decode(String.self) {
            guard let identifier = Self(string: string) else {
                throw DecodingError.dataCorrupted(.init(
                    codingPath: decoder.codingPath,
                    debugDescription: "Invalid identifier of a subspecies: \(string)",
                ))
            }
            self = identifier
            return
        }

        // {"name": "Hill", "source": "PHB", "raceName": "Dwarf", "raceSource": "PHB"}
        // {"source": "PHB", "raceName": "Dragonborn", "raceSource": "PHB"}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        species = try UID(
            container.decode(String.self, forKey: .speciesName),
            source: container.decode(String.self, forKey: .speciesSource),
        )
        name = try container.decodeIfPresent(String.self, forKey: .name) ?? species.name
        source = try container.decode(String.self, forKey: .source)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(string)
    }
}
