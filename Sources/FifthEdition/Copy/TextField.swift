//
//  TextField.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// Field of a value that a ``TextChange`` reaches.
///
/// The fields are those 5etools names in a `replaceTxt` change, which are the same whatever the value. A value ignores
/// fields it doesn't have, and any of its text that isn't a name counts as its entries. Inside a field, a change
/// reaches every string, whatever field of a nested value holds it.
public enum TextField: CaseIterable, Equatable, Hashable, Sendable {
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

public extension TextField {
    /// Fields a text change reaches unless it names others: every field except ``name``.
    static let defaults: Set<Self> = [.entries, .footerEntries, .headerEntries, .text]
}
