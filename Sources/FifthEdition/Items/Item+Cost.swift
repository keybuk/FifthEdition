//
//  Item+Cost.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Item {
    /// What an item costs.
    enum Cost: Equatable, Hashable, Sendable {
        /// Amount in copper pieces, which may be less than one for a thing that is sold by the handful.
        case copper(Double)

        /// Number to multiply by the cost of the item that this is a variant of.
        case multiple(Double)
    }
}
