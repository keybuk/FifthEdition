//
//  Spellcasting.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import MemberwiseInit

/// Spellcasting entry, listing the spells a creature or item can cast.
///
/// Spells are grouped into lists by how often they can be cast: at will (``will``), a number of times per rest or
/// period (``daily``, ``rest``, etc.), or using spell slots by level (``spells``).
@MemberwiseInit(.public, _optionalsDefaultNil: true)
public struct Spellcasting: Equatable, Hashable, Sendable {
    /// Section of a stat block in which the spellcasting is displayed.
    public enum DisplayAs: String, CaseIterable, Codable, Sendable {
        case trait
        case action
        case bonus
        case reaction
        case legendary
        case mythic
    }

    /// Lists of spells within the spellcasting entry.
    public enum List: String, CaseIterable, Codable, Sendable {
        case constant
        case will
        case rest
        case restLong
        case daily
        case weekly
        case monthly
        case yearly
        case ritual
        case spells
        case charges
        case recharge
        case legendary
    }

    /// Spell slots and spells known for a single spell level.
    @MemberwiseInit(.public, _optionalsDefaultNil: true)
    public struct Level: Codable, Equatable, Hashable, Sendable {
        /// Lowest level of slot that can be used, when slots span a range of levels (e.g. warlock slots).
        public var lower: Int?

        /// Number of spell slots of this level.
        public var slots: Int?

        /// Spells of this level, usually as `{@spell}` tags.
        public var spells: [String]
    }

    /// A spell within a spellcasting list.
    @MemberwiseInit(.public, _optionalsDefaultNil: true)
    public struct Spell: Equatable, Hashable, Sendable {
        /// Spell, usually as a `{@spell}` tag.
        @Init(label: "_")
        public var entry: String

        /// Whether the spell is hidden from the rendered list.
        ///
        /// When `nil` the spell is coded as a plain string, otherwise as an object with an explicit `hidden` value.
        public var hidden: Bool?
    }

    /// Number of uses of each spell in a frequency list.
    @MemberwiseInit(.public)
    public struct Uses: Equatable, Hashable, Sendable {
        /// Number of uses.
        @Init(label: "_")
        public var count: Int

        /// Whether the uses apply to each spell in the list, rather than shared between them.
        public var each: Bool = false
    }

    /// Spells grouped by the number of uses per period.
    public typealias Frequency = [Uses: [Spell]]

    /// Name of the spellcasting entry, e.g. "Innate Spellcasting".
    @Init(label: "_")
    public var name: String

    public var source: String?
    public var page: Page?
    public var id: String?
    public var inSrd: SrdReference?
    public var inSrd52: SrdReference?
    public var inBasicRules: Bool?
    public var inBasicRules2024: Bool?

    /// Entries rendered before the spell lists.
    public var headerEntries: [Entry]?

    /// Spells that are constantly active.
    public var constant: [Spell]?

    /// Spells that can be cast at will.
    public var will: [Spell]?

    /// Spells that can only be cast as rituals.
    public var ritual: [Spell]?

    /// Spells usable a number of times per short or long rest.
    public var rest: Frequency?

    /// Spells usable a number of times per long rest.
    public var restLong: Frequency?

    /// Spells usable a number of times per day.
    public var daily: Frequency?

    /// Spells usable a number of times per week.
    public var weekly: Frequency?

    /// Spells usable a number of times per month.
    public var monthly: Frequency?

    /// Spells usable a number of times per year.
    public var yearly: Frequency?

    /// Spells cast by expending a number of charges.
    public var charges: Frequency?

    /// Spells usable on a recharge, keyed by the lowest recharge roll (1–6).
    public var recharge: [Int: [Spell]]?

    /// Spells cast as legendary actions, keyed by the number of legendary actions they cost.
    public var legendary: Frequency?

    /// Spell slots and spells known by spell level (0–9).
    public var spells: [Int: Level]?

    /// Lists that are specified but not rendered, e.g. because they are described in the header.
    public var hidden: Set<List>?

    /// Entries rendered after the spell lists.
    public var footerEntries: [Entry]?

    /// Spellcasting ability.
    public var ability: Ability?

    /// Section of the stat block in which the spellcasting is displayed, implicitly ``DisplayAs/trait``.
    public var displayAs: DisplayAs?

    /// UID of the item providing charges for the ``charges`` spells.
    public var chargesItem: String?

    // TODO: data, ? defs/_entryDataData
}

extension Spellcasting.Spell: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(value)
    }
}

extension Spellcasting.Uses: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        self.init(value)
    }
}

extension Spellcasting.Uses: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        (lhs.count, lhs.each ? 1 : 0) < (rhs.count, rhs.each ? 1 : 0)
    }
}
