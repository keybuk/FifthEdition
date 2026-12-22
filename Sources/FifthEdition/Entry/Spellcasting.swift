//
//  Spellcasting.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import MemberwiseInit

/// Spellcasting entry, listing the spells a creature or item can cast.
///
/// Spells are grouped into a ``List`` by how they can be cast: at will, a number of times per rest or period, using
/// spell slots, etc. Within each list a ``Casting`` gives the number of uses or the level of spell slot, and is the
/// heading under which those spells are shown in a stat block.
///
/// Both ``List`` and ``Casting`` sort in the order a stat block shows them, so iterating the sorted keys of ``spells``
/// gives the lines of the stat block in order.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Spellcasting: Equatable, Hashable, Sendable {
    /// Name of the spellcasting entry, e.g. "Innate Spellcasting".
    ///
    /// May contain inline markup, see <doc:Markup>.
    @Init(label: "_")
    public var name: String

    /// Source identifier.
    public var source: String?

    /// Page number in ``source``.
    public var page: Page?

    /// Identifier of the entry, for linking.
    public var id: String?

    /// Whether this entry is present in SRD 5.1
    public var inSrd: Reference?

    /// Whether this entry is present in SRD 5.2
    public var inSrd52: Reference?

    /// Whether this entry is present in 5e/2014 Basic Rules.
    public var inBasicRules: Bool?

    /// Whether this entry is present in 5.5e/2024 Basic Rules
    public var inBasicRules2024: Bool?

    /// Entries shown before the spell lists.
    public var headerEntries: [Entry] = []

    /// Spells.
    ///
    /// Provides the spells in each ``List``, grouped by the ``Casting`` that says how often they can be cast.
    public var spells: [List: [Casting: [Spell]]] = [:]

    /// Lists in ``spells`` that are not shown, e.g. because ``headerEntries`` describes them.
    public var hidden: Set<List> = []

    /// Entries shown after the spell lists.
    public var footerEntries: [Entry] = []

    /// Spellcasting ability.
    public var ability: Ability?

    /// Section of the stat block in which the spellcasting is displayed.
    public var section: Section = .trait

    /// Item providing the charges for the ``List/charges`` spells.
    public var chargesItem: UID?
}

extension Spellcasting: Named {}

public extension Spellcasting {
    /// How often the spells in part of a list can be cast.
    ///
    /// The case used depends on the ``List``: ``always`` for ``List/constant``, ``List/will`` and ``List/ritual``;
    /// ``recharge(_:)`` for ``List/recharge``; ``slots(level:slots:)`` for ``List/spells``; and ``uses(_:each:)`` for
    /// the rest.
    enum Casting: Equatable, Hashable, Sendable {
        /// Spells can be cast whenever the list allows, without a limit.
        case always

        /// Spells can be cast again after rolling within the range on a d6, e.g. `5...6`.
        case recharge(ClosedRange<Int>)

        /// Spells are cast using spell slots.
        ///
        /// `level` is the range of slot levels that can be used: `4...4` for 4th-level spells, or `1...5` for spells
        /// of 1st through 5th level that are cast with 5th-level slots, as a warlock's are. Cantrips are level
        /// `0...0`.
        ///
        /// When `slots` is zero the spells can be cast at will, as cantrips are.
        case slots(level: ClosedRange<Int>, slots: Int)

        /// Spells can be cast a number of times, or by spending that number of charges or legendary actions.
        ///
        /// When `each` is true the number applies to each spell, rather than being shared between them.
        case uses(Int, each: Bool = false)
    }
}

extension Spellcasting.Casting: Comparable {
    /// Castings are ordered as a stat block lists them.
    ///
    /// Uses and recharges are ordered from the most frequent to the least, with uses of each spell before shared uses
    /// of the same number, and spell slots from the lowest level to the highest.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case (.always, .always): false
        case (.always, _): true
        case (_, .always): false
        case let (.recharge(lhs), .recharge(rhs)):
            (rhs.lowerBound, rhs.upperBound) < (lhs.lowerBound, lhs.upperBound)
        case (.recharge, _): true
        case (_, .recharge): false
        case let (.uses(lhsCount, lhsEach), .uses(rhsCount, rhsEach)):
            if lhsCount != rhsCount { lhsCount > rhsCount } else { lhsEach && !rhsEach }
        case (.uses, _): true
        case (_, .uses): false
        case let (.slots(lhsLevel, lhsSlots), .slots(rhsLevel, rhsSlots)):
            (lhsLevel.upperBound, lhsLevel.lowerBound, lhsSlots) < (rhsLevel.upperBound, rhsLevel.lowerBound, rhsSlots)
        }
    }
}

public extension Spellcasting {
    /// Lists of spells within the spellcasting entry.
    ///
    /// Lists are ordered as a stat block shows them.
    enum List: String, CaseIterable, Codable, Sendable {
        /// Spells that are constantly active.
        case constant

        /// Spells that can be cast at will.
        case will

        /// Spells usable on a recharge.
        case recharge

        /// Spells cast as legendary actions, by the number of legendary actions they cost.
        case legendary

        /// Spells cast by expending a number of charges.
        case charges

        /// Spells usable a number of times per short or long rest.
        case rest

        /// Spells usable a number of times per long rest.
        case longRest = "restLong"

        /// Spells usable a number of times per day.
        case daily

        /// Spells usable a number of times per week.
        case weekly

        /// Spells usable a number of times per month.
        case monthly

        /// Spells usable a number of times per year.
        case yearly

        /// Spells that can only be cast as rituals.
        case ritual

        /// Spells cast using spell slots, by spell level.
        case spells
    }
}

extension Spellcasting.List: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}

public extension Spellcasting {
    /// Section of a stat block in which the spellcasting is displayed.
    enum Section: String, CaseIterable, Codable, Sendable {
        /// Displayed with the creature's traits.
        case trait

        /// Displayed with the creature's actions.
        case action

        /// Displayed with the creature's bonus actions.
        case bonus

        /// Displayed with the creature's reactions.
        case reaction

        /// Displayed with the creature's legendary actions.
        case legendary

        /// Displayed with the creature's mythic actions.
        case mythic
    }
}

public extension Spellcasting {
    /// A spell within a spellcasting list.
    @MemberwiseInit(.public)
    struct Spell: Equatable, Hashable, Sendable {
        /// Text naming the spell.
        ///
        /// Usually inline markup that refers to the spell with a ``MarkupReference``, see <doc:Markup>. It may also
        /// contain other text.
        @Init(label: "_")
        public var entry: String

        /// Whether the spell is not shown in the list.
        public var isHidden: Bool = false
    }
}

extension Spellcasting.Spell: ExpressibleByStringLiteral {
    /// Initialize ``entry`` from a string literal.
    public init(stringLiteral value: String) {
        self.init(value)
    }
}

public extension Spellcasting {
    /// Returns the spells in a list, grouped by how often they can be cast.
    subscript(list: List) -> [Casting: [Spell]]? {
        spells[list]
    }
}
