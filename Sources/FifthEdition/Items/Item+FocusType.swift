//
//  Item+FocusType.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Item {
    /// Type of spellcasting focus.
    enum FocusType: String, CaseIterable, Codable, Sendable {
        /// Arcane focus, such as a crystal or a staff.
        case arcane

        /// Druidic focus, such as a sprig of mistletoe.
        case druidic = "druid"

        /// Holy symbol, such as an amulet.
        case holySymbol = "holy"
    }
}
