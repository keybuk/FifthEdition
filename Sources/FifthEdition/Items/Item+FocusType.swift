//
//  Item+FocusType.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import RawRepresentableOptions

public extension Item {
    /// Type of spellcasting focus.
    ///
    /// Homebrew may have types of its own.
    @RawRepresentableOptions
    struct FocusType: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Arcane focus, such as a crystal or a staff.
        public static var arcane: Self

        /// Druidic focus, such as a sprig of mistletoe.
        @Option("druid") public static var druidic: Self

        /// Holy symbol, such as an amulet.
        @Option("holy") public static var holySymbol: Self
    }
}
