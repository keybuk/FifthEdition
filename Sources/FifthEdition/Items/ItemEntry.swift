//
//  ItemEntry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Text that several items share.
///
/// The ten rings of resistance have the same text, but for the type of damage and the gem that each is set with. An
/// item that uses shared text has ``Item/hasReferences`` set, and names it in ``Item/entries``.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct ItemEntry: Equatable, Hashable, Sendable {
    /// Name of the text.
    public var name: String

    /// Source identifier the text comes from.
    public var source: String

    /// The text, in which `{{item.resist}}` and the like stand for properties of the item.
    public var entries: [Entry] = []
}

public extension ItemEntry {
    /// Identifier used to refer to this text.
    var uid: UID {
        UID(name, source: source)
    }
}
