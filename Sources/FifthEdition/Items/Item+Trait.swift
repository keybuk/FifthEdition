//
//  Item+Trait.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Item {
    /// What an item is for, in broad terms.
    enum Trait: String, CaseIterable, Codable, Sendable {
        /// Used up when it is used.
        case consumable = "Consumable"

        /// Something to drink.
        case drink = "Drink"

        /// Something to eat.
        case food = "Food"

        /// Makes food or water.
        case makesFoodOrWater = "Makes Food or Water"

        /// On a table of trinkets.
        case trinket = "Trinket"
    }
}
