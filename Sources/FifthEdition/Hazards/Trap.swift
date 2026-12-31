//
//  Trap.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Trap for the unwary.
///
/// The books describe traps in different ways. Most have a ``trigger``, and a description of what happens next. Those
/// of Xanathar's Guide to Everything have separate descriptions of their effect, or of the elements of a trap that acts
/// in turns, see ``TrapType/isDescribedInSections``.
///
/// ## Parsing
/// The collection of traps in the 5etools data is obtained by parsing ``TrapsAndHazards`` and iterating the
/// ``TrapsAndHazards/traps`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Trap: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the trap.
    public var name: String

    /// Other names the trap is known by.
    ///
    /// Used for searching.
    public var alias: Set<String> = []

    // MARK: Source

    /// Source identifier this trap comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this trap is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this trap is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this trap is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this trap is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Whether this trap is from a legacy source.
    public var isLegacy: Bool = false

    /// Other sources that the trap comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that reference the trap.
    public var referenceSources: Set<String> = []

    /// Where the trap is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    // MARK: Stats

    /// Type of the trap.
    public var type: TrapType

    /// How dangerous the trap is, to characters of different levels.
    public var ratings: Set<ThreatRating> = []

    /// How long the trap lasts once it is triggered.
    public var duration: Set<EffectDuration> = []

    /// Bonus that a haunted trap uses for its effects, and that makes it harder to notice.
    public var hauntBonus: AbilityModifier?

    /// When a complex trap acts.
    public var initiative: Initiative?

    // MARK: Entry

    /// Description of the trap.
    public var entries: [Entry] = []

    /// What sets off the trap.
    public var trigger: [Entry] = []

    /// What a simple trap does.
    public var effect: [Entry] = []

    /// What a complex trap does on each of its turns.
    public var activeElements: [Entry] = []

    /// How a complex trap changes over time.
    public var dynamicElements: [Entry] = []

    /// What a complex trap does even when it is not its turn.
    public var constantElements: [Entry] = []

    /// How to notice, avoid, or disable the trap.
    public var countermeasures: [Entry] = []

    // MARK: Media

    /// Whether there is lore about the trap.
    public var hasFluff: Bool = false

    /// Whether there are images of the trap.
    public var hasFluffImages: Bool = false
}

extension Trap: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .trap
}

extension Trap: EditionStoring {}

extension Trap: FluffProviding {
    /// Kind of content that the fluff of a trap is.
    public static let fluffEntity: Entity = .trapFluff
}
