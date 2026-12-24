//
//  Item+Weight.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Item {
    /// What an item weighs.
    enum Weight: Equatable, Hashable, Sendable {
        /// Number to multiply by the weight of the item that this is a variant of.
        case multiple(Double)

        /// Weight in pounds, and a note about when it weighs that, such as `(full)`.
        case pounds(Double, note: String? = nil)
    }
}
