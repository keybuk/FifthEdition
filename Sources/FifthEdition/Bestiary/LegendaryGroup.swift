//
//  LegendaryGroup.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Lair actions and regional effects of a legendary creature.
///
/// A creature refers to its legendary group with ``Creature/legendaryGroup``, and several creatures may share one, such
/// as the adult and ancient dragons of a color.
///
/// ## Parsing
/// The collection of legendary groups in the 5etools data is obtained by parsing ``LegendaryGroups`` and iterating the
/// ``LegendaryGroups/legendaryGroups`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct LegendaryGroup: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the legendary group, usually that of the kind of creature that has it.
    @Init(label: "_")
    public var name: String

    // MARK: Source

    /// Source identifier this legendary group comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this legendary group is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this legendary group is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this legendary group is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this legendary group is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Sources that add to the legendary group.
    public var additionalSources: Set<Citation> = []

    /// Where the legendary group is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Legendary group that this is a copy of.
    ///
    /// Set when the legendary group is decoded as a ``Copy`` of its parent. It is encoded along with every property
    /// that was taken from the parent.
    public var copyOf: UID?

    /// Versions of the legendary group: one for each template that it is printed with.
    ///
    /// Each is a complete legendary group that ``LegendaryGroups`` decodes right after this one, with ``versionOf`` set
    /// to its ``uid``. A legendary group decoded on its own holds the identities of the versions it writes, without
    /// them.
    public var versions: [UID] = []

    /// Legendary group that this is a version of.
    ///
    /// Set on each of the ``versions`` that ``LegendaryGroups`` decodes. A version is complete, as a legendary group of
    /// its own.
    public var versionOf: UID?

    // MARK: Entry

    /// Actions that the creature can take in its lair, on initiative count 20.
    public var lairActions: [Entry] = []

    /// Effects that the creature has on the land around its lair.
    public var regionalEffects: [Entry] = []

    /// How to run an encounter with the creature as a mythic one.
    public var mythicEncounter: [Entry] = []
}

extension LegendaryGroup: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .legendaryGroup
}

extension LegendaryGroup: EditionStoring {}
