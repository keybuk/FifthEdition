//
//  Prerequisite+ClassGroup.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import RawRepresentableOptions

public extension Prerequisite {
    /// Group of classes that play a similar part.
    @RawRepresentableOptions
    struct ClassGroup: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Classes that have Expertise, such as the rogue.
        public static var expert: Self

        /// Classes that cast arcane spells, such as the wizard.
        public static var mage: Self

        /// Classes that draw on divine or primal power, such as the cleric.
        public static var priest: Self

        /// Classes that fight, such as the fighter.
        public static var warrior: Self
    }
}
