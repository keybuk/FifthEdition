//
//  Item+PoisonType.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Item {
    /// Way that a poison gets to its victim.
    enum PoisonType: String, CaseIterable, Codable, Sendable {
        /// Smeared on something that the victim touches.
        case contact

        /// Eaten or drunk by the victim.
        case ingested

        /// Breathed in by the victim.
        case inhaled

        /// Put on a weapon that wounds the victim.
        case injury
    }
}

extension Item.PoisonType: Comparable {
    /// Compares by the order of the cases, which is alphabetical as in the books.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}
