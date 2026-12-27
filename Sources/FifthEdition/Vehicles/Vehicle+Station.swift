//
//  Vehicle+Station.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Vehicle {
    /// Place on a vehicle that its crew operate, such as a weapon or the helm.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Station: Equatable, Hashable, Sendable {
        /// Name of the station.
        public var name: String

        /// How many of the station there are, when there are several alike.
        public var count: Int?

        /// Number of creatures that it takes to operate the station.
        public var crew: Int?

        /// Sizes that the station may have.
        public var sizes: Sizes = []

        /// How hard the station is to hit.
        public var armorClass: Int?

        /// Damage that the station takes before it is destroyed.
        public var hitPoints: Int?

        /// What the station costs, and what its ammunition costs.
        public var costs: [Cost] = []

        /// Description of the station.
        public var entries: [Entry] = []

        /// Actions that a creature can take while it operates the station.
        public var actions: [Creature.Action] = []
    }
}

public extension Vehicle.Station {
    /// What a station, or its ammunition, costs.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Cost: Equatable, Hashable, Sendable {
        /// Amount that it costs, or `nil` when it has none of its own.
        @Init(label: "_")
        public var cost: FifthEdition.Cost?

        /// What the cost is for, or why there is none.
        public var note: String?
    }
}
