//
//  Item+Recharge.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Item {
    /// When an item regains the charges that it has spent.
    enum Recharge: String, CaseIterable, Codable, Sendable {
        /// After a hundred years.
        case century

        /// At dawn.
        case dawn

        /// After ten years.
        case decade

        /// At dusk.
        case dusk

        /// When the character finishes a long rest.
        case longRest = "restLong"

        /// At midnight.
        case midnight

        /// After a month.
        case month

        /// Every round.
        case round

        /// When the character finishes a short rest.
        case shortRest = "restShort"

        /// After a week.
        case week

        /// After a year.
        case year

        /// When the text of the item says.
        case special
    }
}
