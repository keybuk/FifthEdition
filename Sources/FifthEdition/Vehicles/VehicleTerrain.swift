//
//  VehicleTerrain.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Where a vehicle travels.
public enum VehicleTerrain: String, CaseIterable, Codable, Sendable {
    /// Through the air.
    case air

    /// Over land.
    case land

    /// On, or under, the water.
    case sea

    /// Through Wildspace and the Astral Sea.
    case space
}

extension VehicleTerrain: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
