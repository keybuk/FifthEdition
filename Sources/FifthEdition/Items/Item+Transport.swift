//
//  Item+Transport.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Item {
    /// How a mount or a vehicle carries people and things.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Transport: Equatable, Hashable, Sendable {
        /// Armor Class of the vehicle.
        public var armorClass: Int?

        /// Tons of cargo that the vehicle can carry.
        public var cargo: Double?

        /// Pounds that the mount can carry.
        public var carryingCapacity: Int?

        /// Number of people that the vehicle needs to run it.
        public var crew: ClosedRange<Int>?

        /// Damage that the vehicle ignores when it takes less at once.
        public var damageThreshold: Int?

        /// Hit points of the vehicle.
        public var hitPoints: Int?

        /// Speed of the vehicle in miles per hour.
        public var milesPerHour: Double?

        /// Number of passengers that the vehicle can carry.
        public var passengers: Int?

        /// Cost in copper pieces to send 100 pounds of cargo a mile.
        public var shippingCost: Int?

        /// Speed in feet of the mount.
        public var speed: Int?

        /// Cost in copper pieces for a passenger to travel a mile.
        public var travelCost: Int?
    }
}
