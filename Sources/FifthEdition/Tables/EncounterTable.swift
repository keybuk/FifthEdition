//
//  EncounterTable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Table of encounters that is rolled on to find what the characters meet.
///
/// The table doesn't have a name of its own, but takes it from the ``EncounterTableGroup`` that it belongs to. Use
/// ``EncounterTableGroup/printedTables(locale:)`` to display it.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct EncounterTable: Equatable, Hashable, Sendable {
    /// Caption of the table, or `nil` when it is made from the name of the group.
    public var caption: String?

    /// Text before the name of the group in the caption, such as "Chaotic".
    public var captionPrefix: String?

    /// Text after the name of the group in the caption, such as "Undersigil".
    public var captionSuffix: String?

    /// Page number in the source of the group, when it differs from that of the group.
    public var page: Page?

    /// Levels of the characters that the encounters are for, or `nil` if they are for any.
    public var levels: ClosedRange<Int>?

    /// Dice rolled to find the encounter.
    public var dice: Dice?

    /// Whether the attitude of the creatures is rolled for too.
    public var hasAttitudes: Bool = false

    /// Rows of the table, in the order of the rolls that match them.
    public var rows: [Row]

    /// Footnotes shown below the table.
    public var footnotes: [Entry] = []
}

public extension EncounterTable {
    /// Row of a table of encounters.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Row: Equatable, Hashable, Sendable {
        /// Rolls that match the row.
        public var rolls: ClosedRange<Int>

        /// What the characters meet.
        public var encounter: Entry

        /// Attitude of the creatures toward the characters, usually dice to roll for it.
        ///
        /// The creatures are hostile on a result of 4 or lower, indifferent on 5 to 8, and friendly on 9 or higher.
        public var attitude: Entry?
    }
}
