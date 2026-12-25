//
//  Vehicle+Capacity.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Vehicle {
    /// How many creatures a vehicle carries.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Capacity: Codable, Equatable, Hashable, Sendable {
        /// Number of creatures that it takes to operate the vehicle.
        public var crew: Int?

        /// Human-readable text about the crew, which follows their number and may contain inline markup, see
        /// <doc:Markup>.
        public var crewNote: String?

        /// Number of other creatures that the vehicle has room for.
        public var passengers: Int?
    }
}
