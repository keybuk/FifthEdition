//
//  Entry+Statblock.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Statblock, by reference.
    ///
    /// Either ``tag`` or ``prop`` gives the kind of content that the statblock is for, and ``reference`` identifies
    /// the content itself.
    ///
    /// ## Formatting
    /// Format the name of the statblock as a string with ``FormatStyle``, or as an attributed string that refers to its
    /// content with ``FormatStyle/Attributed``.
    /// ```swift
    /// Entry.Statblock(name: "Goblin", source: "MM", tag: .creature).formatted(.statblock)
    /// // "Goblin"
    /// ```
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Statblock: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Kind of content that the statblock refers to, such as ``FifthEdition/Entity/spell``.
        public var tag: Entity?

        /// Kind of content that the statblock is for when it isn't that of ``tag``, such as
        /// ``FifthEdition/Entity/creatureFluff``.
        public var prop: Entity?

        /// Abbreviation of the referenced statblock, for content referenced by abbreviation.
        public var abbreviation: String?

        /// Name to display in place of the statblock's name.
        public var displayName: String?

        /// Hash of the referenced statblock.
        public var hash: String?

        /// Style of the statblock.
        public var style: Style?

        /// Height to keep free for the statblock until its content is loaded.
        public var slotSize: SlotSize?

        /// Whether the statblock is collapsed by default.
        public var collapsed: Bool?

        /// Pantheon of a referenced deity.
        public var pantheon: String?

        /// Set of a referenced card.
        public var set: String?

        /// Short name of a referenced subclass.
        public var shortName: String?

        /// Class name of a referenced subclass.
        public var className: String?

        /// Class source of a referenced subclass.
        public var classSource: String?
    }
}

extension Entry.Statblock: Entry.Common {}

public extension Entry.Statblock {
    /// Height kept free for a statblock until its content is loaded.
    enum SlotSize: String, Codable, Equatable, Hashable, Sendable {
        // In order of height.

        /// 120 pixels, as for a skill.
        case pixels120 = "120"

        /// 200 pixels, as for a feat.
        case pixels200 = "200"

        /// 360 pixels, as for a spell.
        case pixels360 = "360"

        /// 600 pixels, as for a creature.
        case pixels600 = "600"

        /// 800 pixels, as for a 2014 background.
        case pixels800 = "800"

        /// 1,000 pixels, as for a class.
        case pixels1000 = "1000"
    }
}

public extension Entry.Statblock {
    /// Style of a statblock.
    enum Style: String, Codable, Equatable, Hashable, Sendable {
        /// Part of the content around it, such as that of a card, rather than set apart from it.
        case inset

        /// Narrower than the text around it.
        case narrow
    }
}
