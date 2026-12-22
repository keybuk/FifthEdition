//
//  Creature+Variant.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import MemberwiseInit

public extension Creature {
    /// Variant of a creature, shown in a box beneath its stat block.
    ///
    /// Most variants only describe something in prose, such as another tactic or a note on lore. One with a
    /// ``version`` also makes a second stat block, which ``Bestiary`` decodes as one of the creature's
    /// ``Creature/versions``.
    ///
    /// ```swift
    /// let variant = Creature.Variant(
    ///     .variant(Entry.Entries(name: "Yugoloth Summoning", entries: [...])),
    ///     version: Creature.Variant.Version(name: "Arcanaloth (Summoner)", adds: .namedEntries(to: .action)),
    /// )
    /// ```
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Variant: Equatable, Hashable, Sendable {
        /// Text of the variant, an ``Entry/variant(_:)`` or ``Entry/inset(_:)`` entry.
        @Init(label: "_")
        public var entry: Entry

        /// Token of the variant, when it has art of its own.
        public var token: CreatureToken?

        /// How the variant makes a second stat block, when it does.
        public var version: Version?
    }
}

extension Creature.Variant: Named {
    /// Name of the variant, the name of its ``entry``.
    public var name: String {
        get { entry.name }
        set { entry.name = newValue }
    }
}

public extension Creature.Variant {
    /// Entries of the variant, those of its ``entry``.
    var entries: [Entry] {
        switch entry {
        case let .inset(entries), let .variant(entries): entries.entries
        default: []
        }
    }

    /// Source of the variant, when it differs from that of the creature.
    var source: String? {
        switch entry {
        case let .inset(entries), let .variant(entries): entries.source
        default: nil
        }
    }
}
