//
//  NameTable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Table of names that is rolled on to name a character.
///
/// The table belongs to a ``NameTableGroup``, which says whose names they are. Use
/// ``NameTableGroup/printedTables(locale:)`` to display it.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct NameTable: Codable, Equatable, Hashable, Sendable {
    /// Which of the names of the group the table has, such as "Female" or "Clan".
    public var option: String

    /// Page number in the source of the group, when it differs from that of the group.
    public var page: Page?

    /// Dice rolled to find the name.
    public var dice: Dice?

    /// Rows of the table, in the order of the rolls that match them.
    public var rows: [Row]
}

public extension NameTable {
    /// Row of a table of names.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Row: Equatable, Hashable, Sendable {
        /// Rolls that match the row.
        public var rolls: ClosedRange<Int>

        /// Name that is found, which may contain inline markup, see <doc:Markup>.
        public var name: String
    }
}
