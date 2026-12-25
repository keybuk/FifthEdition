//
//  Vehicle+Terrain.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Vehicle {
    /// Where a vehicle travels.
    enum Terrain: String, CaseIterable, Codable, Sendable {
        /// Through the air.
        case air

        /// Over land.
        case land

        /// On, or under, the water.
        case sea

        /// Through Wildspace and the Astral Sea.
        case space
    }
}

extension Vehicle.Terrain: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
