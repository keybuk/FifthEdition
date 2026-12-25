//
//  Vehicle+HitPoints.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Vehicle {
    /// Damage that a vehicle, or a part of one, takes before it is destroyed.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct HitPoints: Equatable, Hashable, Sendable {
        /// Number of hit points.
        @Init(label: "_")
        public var hitPoints: Int

        /// What happens as the part takes damage, which may contain inline markup, see <doc:Markup>.
        public var note: String?

        /// Least amount of damage from a single source that harms the vehicle; it ignores any less.
        public var damageThreshold: Int?

        /// Least amount of damage from a single source that causes the vehicle a mishap.
        public var mishapThreshold: Int?
    }
}

extension Vehicle.HitPoints: Codable {
    enum CodingKeys: String, CodingKey {
        case hitPoints = "hp"
        case note = "hpNote"
        case damageThreshold = "dt"
        case mishapThreshold = "mt"
    }
}
