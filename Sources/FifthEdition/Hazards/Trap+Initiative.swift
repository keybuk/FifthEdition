//
//  Trap+Initiative.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Trap {
    /// When a trap acts, once it is triggered.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Initiative: Equatable, Hashable, Sendable {
        /// Turns that the trap has in each round.
        @Init(label: "_")
        public var turns: Turns

        /// Note about the turns, which may contain inline markup, see <doc:Markup>.
        public var note: String?
    }
}

public extension Trap.Initiative {
    /// Turns that a trap has in each round, by their initiative counts.
    enum Turns: Int, CaseIterable, Codable, Sendable {
        /// Turn on initiative count 10.
        case ten = 1

        /// Turn on initiative count 20.
        case twenty = 2

        /// Turns on initiative counts 20 and 10.
        case twentyAndTen = 3
    }
}
