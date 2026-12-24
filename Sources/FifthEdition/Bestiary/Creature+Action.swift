//
//  Creature+Action.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/25.
//

import MemberwiseInit

public extension Creature {
    /// Action, reaction or other ability of a creature.
    @MemberwiseInit(.public)
    struct Action: Codable, Equatable, Hashable, Sendable {
        /// Name of the action, which may contain inline markup, see <doc:Markup>.
        @Init(label: "_")
        public var name: String

        /// Description of the action.
        public var entries: [Entry]
    }
}

extension Creature.Action: Named {}
