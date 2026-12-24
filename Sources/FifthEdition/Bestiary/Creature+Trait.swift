//
//  Creature+Trait.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/25.
//

import MemberwiseInit

public extension Creature {
    /// Special trait of a creature.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Trait: Codable, Equatable, Hashable, Sendable {
        /// How a trait is displayed.
        public enum TraitType: String, Codable, Sendable {
            /// Displayed as an ordinary trait.
            case entries

            /// Displayed as an inset box.
            case inset
        }

        /// Name of the trait, which may contain inline markup, see <doc:Markup>.
        @Init(label: "_")
        public var name: String

        /// Description of the trait.
        public var entries: [Entry]

        /// How the trait is displayed.
        public var type: TraitType?

        /// Position of the trait, which places it before any trait without one.
        public var sort: Int?
    }
}

extension Creature.Trait: Named {}
