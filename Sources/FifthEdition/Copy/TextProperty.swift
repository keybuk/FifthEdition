//
//  TextProperty.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// Property of a value that a ``TextChange`` reaches.
///
/// A change names the same properties whatever the value it changes. A value ignores properties it doesn't have, and
/// any of its text that isn't a name counts as its entries. Inside a property, a change reaches every string, whatever
/// property of a nested value holds it.
public enum TextProperty: CaseIterable, Equatable, Hashable, Sendable {
    // These are the properties that 5etools names in a replaceTxt change.

    /// Caption of a table, which also counts as one of its ``entries``.
    case caption

    /// Labels of the columns of a class's table, see ``ClassTableGroup/columns``.
    case columnLabels

    /// Entries of the value, and any other text it holds that isn't a name.
    case entries

    /// Entries shown after the spells of a spellcasting entry.
    case footerEntries

    /// Entries shown before the spells of a spellcasting entry.
    case headerEntries

    /// Note on the hit points of part of a ship, see ``Vehicle/HitPoints/note``.
    case hitPointsNote

    /// Items of a list, which also count as its ``entries``.
    case items

    /// Ways that part of a ship moves it, see ``Vehicle/Ship/Component/locomotion``.
    case locomotion

    /// Name of the value.
    case name

    /// How fast part of a ship moves it, see ``Vehicle/Ship/Component/speeds``.
    case speeds

    /// The value itself, when it is a string.
    case text
}

public extension TextProperty {
    /// Properties a text change reaches unless it names others: the entries of the value, with any that come before or
    /// after them, and the value itself.
    static let defaults: Set<Self> = [.caption, .entries, .footerEntries, .headerEntries, .text]
}
