//
//  HoardMagicItems.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Magic items that are found in a hoard.
///
/// Each is found by rolling on a ``MagicItemTable``.
@MemberwiseInit(.public)
public struct HoardMagicItems: Equatable, Hashable, Sendable {
    /// Dice to roll for the number of them.
    public var amount: Dice

    /// Table that each one is found in.
    public var table: TableChoice
}

public extension HoardMagicItems {
    /// Table that a magic item is found in.
    enum TableChoice: Equatable, Hashable, Sendable {
        /// Table for the level of the characters, which has the type ``MagicItemTable/TableType/levels(_:)``.
        case characterLevel

        /// Table of a type.
        case fixed(MagicItemTable.TableType)

        /// Table that is found by rolling a d100, and comparing it with the rows.
        case rolled([Row])
    }
}

public extension HoardMagicItems {
    /// Row of a table that says which table a magic item is found in.
    @MemberwiseInit(.public)
    struct Row: Equatable, Hashable, Sendable {
        /// Rolls of a d100 that match the row.
        public var rolls: ClosedRange<Int>

        /// Type of the table.
        public var type: MagicItemTable.TableType

        /// Items to choose from instead of rolling on the table.
        public var alternative: MagicItemFilter
    }
}
