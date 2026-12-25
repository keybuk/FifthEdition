//
//  Vehicle+Ship+Component.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Vehicle.Ship {
    /// Part of a ship that can be damaged on its own, such as its helm, sails, or a weapon.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Component: Equatable, Hashable, Sendable {
        /// Name of the component.
        public var name: String

        /// How many of the component there are, when there are several alike.
        public var count: Int?

        /// How hard the component is to hit.
        public var armorClass: Int?

        /// Damage that the component takes before it is destroyed.
        public var hitPoints: Vehicle.HitPoints?

        /// Whether the component that moves the ship is also what steers it.
        public var isControl: Bool = false

        /// How the component moves the ship, for each way that it can.
        public var locomotion: [Mode] = []

        /// How fast the component moves the ship, for each way that it can.
        public var speeds: [Mode] = []

        /// Description of the component.
        public var entries: [Entry] = []
    }
}

public extension Vehicle.Ship.Component {
    /// Way that a component moves a ship.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Mode: Codable, Equatable, Hashable, Sendable {
        /// Name of the way that the ship moves, such as "water".
        public var mode: String

        /// Description of how, or how fast, the ship moves.
        public var entries: [Entry]
    }
}
