//
//  Hazard.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Danger that nobody set, such as quicksand or extreme cold.
///
/// ## Parsing
/// The collection of hazards in the 5etools data is obtained by parsing ``TrapsAndHazards`` and iterating the
/// ``TrapsAndHazards/hazards`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Hazard: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the hazard.
    public var name: String

    /// Other names the hazard is known by.
    ///
    /// Used for searching.
    public var alias: Set<String> = []

    // MARK: Source

    /// Source identifier this hazard comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this hazard is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this hazard is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this hazard is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this hazard is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Whether this hazard is from a legacy source.
    public var isLegacy: Bool = false

    /// Other sources that the hazard comes from.
    public var otherSources: Set<Citation> = []

    /// Where the hazard is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    // MARK: Stats

    /// Type of the hazard.
    public var type: HazardType = .general

    /// How dangerous the hazard is, to characters of different levels.
    public var ratings: Set<ThreatRating> = []

    // MARK: Entry

    /// Description of the hazard.
    public var entries: [Entry] = []

    // MARK: Media

    /// Whether there is lore about the hazard.
    public var hasFluff: Bool = false

    /// Whether there are images of the hazard.
    public var hasFluffImages: Bool = false
}

extension Hazard: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .hazard
}

extension Hazard: EditionStoring {}

extension Hazard: FluffProviding {
    /// Kind of content that the fluff of a hazard is.
    public static let fluffEntity: Entity = .hazardFluff
}
