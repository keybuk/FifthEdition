//
//  CharacterClass+Equipment.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import MemberwiseInit

public extension CharacterClass {
    /// Equipment that a class gives to a new character.
    ///
    /// Classes from the 2024 books describe it with ``entries``, and those from the 2014 books with ``items`` and
    /// ``goldAlternative``. The ``options`` are the same equipment by what it is.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Equipment: Equatable, Hashable, Sendable {
        /// Whether the character has the equipment of their background as well.
        public var isInAdditionToBackground: Bool = false

        /// Description of the equipment, as in 2024 books.
        public var entries: [Entry] = []

        /// Each item, or choice of items, as in 2014 books.
        ///
        /// May contain inline markup, see <doc:Markup>.
        public var items: [String] = []

        /// Gold that a character may have in place of ``items``, as in 2014 books.
        ///
        /// May contain inline markup, see <doc:Markup>.
        public var goldAlternative: String?

        /// The equipment, all of which the character has, and the choices they make.
        public var options: [StartingEquipment] = []
    }
}
