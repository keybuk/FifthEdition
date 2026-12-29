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

    /// Name of the value.
    case name

    /// The value itself, when it is a string.
    case text
}

public extension TextProperty {
    /// Properties a text change reaches unless it names others: every property except
    /// ``columnLabels`` and ``name``.
    static let defaults: Set<Self> = [.caption, .entries, .footerEntries, .headerEntries, .text]
}
