//
//  Prerequisite+Patron.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import RawRepresentableOptions

public extension Prerequisite {
    /// Patron that a warlock serves.
    @RawRepresentableOptions
    struct Patron: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Lord or lady of the fey.
        @Option("The Archfey") public static var archfey: Self

        /// Fiend from the lower planes.
        @Option("The Fiend") public static var fiend: Self

        /// Being whose nature is utterly foreign to reality.
        @Option("The Great Old One") public static var greatOldOne: Self

        /// Force that manifests in sentient weapons.
        @Option("The Hexblade") public static var hexblade: Self

        /// Queen of the Shadowfell.
        @Option("The Raven Queen") public static var ravenQueen: Self

        /// Being who sends their warlocks in search of knowledge.
        @Option("The Seeker") public static var seeker: Self
    }
}
