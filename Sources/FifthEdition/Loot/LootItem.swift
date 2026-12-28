//
//  LootItem.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Item in a row of a table of loot.
///
/// A row either names one item, or says how to choose it from several with ``choice`` or by rolling again on ``items``.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct LootItem: Equatable, Hashable, Sendable {
    /// Rolls that match the row.
    ///
    /// The rolls of a table are of a d100. Those of ``items`` are of a die with as many sides as the highest of them.
    public var rolls: ClosedRange<Int>

    /// Name of the item, which may contain inline markup, see <doc:Markup>, or `nil` when only ``choice`` describes it.
    public var item: String?

    /// Level of the spell on a spell scroll, which is zero for a cantrip.
    public var spellLevel: Int?

    /// Items to roll again for.
    public var items: [LootItem] = []

    /// Items to choose one of.
    public var choice: Choice?
}

public extension LootItem {
    /// Items that one is chosen from.
    enum Choice: Equatable, Hashable, Sendable {
        /// Item in any of these groups of items.
        case groups([UID])

        /// Any of these items.
        case items([UID])

        /// Any item with these properties.
        case matching(MagicItemFilter)

        /// Item that is any of these magic variants.
        case variants([UID])
    }
}
