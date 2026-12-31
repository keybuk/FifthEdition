//
//  Boon.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import MemberwiseInit
import RawRepresentableOptions

/// Gift from a sinister power, such as a demon lord, to a creature that serves it.
///
/// ## Parsing
/// The collection of boons in the 5etools data is obtained by parsing ``CultsAndBoons`` and iterating the
/// ``CultsAndBoons/boons`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Boon: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the boon.
    public var name: String

    // MARK: Source

    /// Source identifier this boon comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this boon is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this boon is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this boon is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this boon is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Other sources that the boon comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that reference the boon.
    public var referenceSources: Set<String> = []

    /// Where the boon is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Boon that this is a copy of.
    ///
    /// Set when the boon is decoded as a ``Copy`` of its parent. It is encoded along with every property that was taken
    /// from the parent.
    public var copyOf: UID?

    // MARK: Stats

    /// Type of the boon.
    public var type: BoonType

    // MARK: Entry

    /// Changes that the boon makes to the ability scores of its recipient.
    public var abilityScoreAdjustment: Entry?

    /// Spells that the recipient of the boon can cast.
    public var signatureSpells: Entry?

    /// Description of the boon, with the traits that its recipient gains.
    public var entries: [Entry]
}

extension Boon: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .boon
}

extension Boon: EditionStoring {}

public extension Boon {
    /// Type of a boon, for the kind of being that grants it.
    @RawRepresentableOptions
    struct BoonType: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Gift from a demon.
        @Option("Demonic") public static var demonic: Self
    }
}
