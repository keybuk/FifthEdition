//
//  VehicleHull.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// How hard the hull of a vehicle is to damage.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct VehicleHull: Equatable, Hashable, Sendable {
    /// How hard the hull is to hit.
    public var armorClass: Int

    /// What the hull is made of.
    public var materials: [String] = []

    /// Damage that the hull takes before the vehicle is destroyed.
    public var hitPoints: VehicleHitPoints
}

extension VehicleHull: Codable {
    enum CodingKeys: String, CodingKey {
        case armorClass = "ac"
        case materials = "acFrom"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        armorClass = try container.decode(Int.self, forKey: .armorClass)
        materials = try container.decodeIfPresent([String].self, forKey: .materials) ?? []
        // The hit points are beside the Armor Class, not in an object of their own.
        hitPoints = try VehicleHitPoints(from: decoder)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(armorClass, forKey: .armorClass)
        try container.encodeIfPresent(!materials.isEmpty ? materials : nil, forKey: .materials)
        try hitPoints.encode(to: encoder)
    }
}
