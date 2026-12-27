//
//  Vehicle+Station+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Vehicle.Station: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case sizes = "size"
        case armorClass = "ac"
        case hitPoints = "hp"
        case count
        case crew
        case costs
        case entries
        case actions = "action"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        sizes = try Sizes(container.decodeIfPresent(Set<Size>.self, forKey: .sizes) ?? [])
        armorClass = try container.decodeIfPresent(Int.self, forKey: .armorClass)
        hitPoints = try container.decodeIfPresent(Int.self, forKey: .hitPoints)
        count = try container.decodeIfPresent(Int.self, forKey: .count)
        crew = try container.decodeIfPresent(Int.self, forKey: .crew)
        costs = try container.decodeIfPresent([Cost].self, forKey: .costs) ?? []
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        actions = try container.decodeIfPresent([Creature.Action].self, forKey: .actions) ?? []
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(!sizes.sizes.isEmpty ? sizes.sizes : nil, forKey: .sizes)
        try container.encodeIfPresent(armorClass, forKey: .armorClass)
        try container.encodeIfPresent(hitPoints, forKey: .hitPoints)
        try container.encodeIfPresent(count, forKey: .count)
        try container.encodeIfPresent(crew, forKey: .crew)
        try container.encodeIfPresent(!costs.isEmpty ? costs : nil, forKey: .costs)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeIfPresent(!actions.isEmpty ? actions : nil, forKey: .actions)
    }
}

extension Vehicle.Station.Cost: Codable {
    enum CodingKeys: String, CodingKey {
        case cost
        case note
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        cost = try container.decodeIfPresent(Double.self, forKey: .cost).map(FifthEdition.Cost.copper)
        note = try container.decodeIfPresent(String.self, forKey: .note)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        if case let .copper(copper)? = cost {
            try container.encode(copper, forKey: .cost)
        }
        try container.encodeIfPresent(note, forKey: .note)
    }
}
