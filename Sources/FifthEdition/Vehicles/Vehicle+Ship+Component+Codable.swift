//
//  Vehicle+Ship+Component+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Vehicle.Ship.Component: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case isControl
        case armorClass = "ac"
        case hp
        case hpNote
        case dt
        case count
        case locomotion
        case speeds = "speed"
        case entries
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        isControl = try container.decodeIfPresent(Bool.self, forKey: .isControl) ?? false
        armorClass = try container.decodeIfPresent(Int.self, forKey: .armorClass)
        // The hit points are beside the other properties, not in an object of their own.
        hitPoints = container.contains(.hp) ? try Vehicle.HitPoints(from: decoder) : nil
        count = try container.decodeIfPresent(Int.self, forKey: .count)
        locomotion = try container.decodeIfPresent([Mode].self, forKey: .locomotion) ?? []
        speeds = try container.decodeIfPresent([Mode].self, forKey: .speeds) ?? []
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(isControl ? true : nil, forKey: .isControl)
        try container.encodeIfPresent(armorClass, forKey: .armorClass)
        try hitPoints?.encode(to: encoder)
        try container.encodeIfPresent(count, forKey: .count)
        try container.encodeIfPresent(!locomotion.isEmpty ? locomotion : nil, forKey: .locomotion)
        try container.encodeIfPresent(!speeds.isEmpty ? speeds : nil, forKey: .speeds)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
    }
}
