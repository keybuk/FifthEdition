//
//  ClassTableGroup.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import MemberwiseInit

/// Columns that a class or subclass adds to the table of its class.
///
/// For example, the first rows of the column for the damage that a barbarian's rage adds:
/// ```swift
/// let group = ClassTableGroup(columns: ["Rage Damage"], rows: .entries([
///     [.bonus(.init(value: 2))],
///     [.bonus(.init(value: 2))],
///     ...
/// ]))
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct ClassTableGroup: Equatable, Hashable, Sendable {
    /// Title printed above all of the columns, or `nil` when they have none.
    public var title: String?

    /// Subclasses that the columns are for, or empty for every character of the class.
    public var subclasses: Set<UID> = []

    /// Labels of the columns.
    ///
    /// May contain inline markup, see <doc:Markup>.
    public var columns: [String]

    /// Cells of the columns, with a row for each level from 1.
    public var rows: Rows
}

public extension ClassTableGroup {
    /// Rows of a group of columns.
    enum Rows: Equatable, Hashable, Sendable {
        /// Cells of each row.
        case entries([[Entry]])

        /// Number of spell slots that each row gives, for each level of spell from 1.
        case spellSlots([[Int]])
    }
}
