//
//  Cult.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import MemberwiseInit
import RawRepresentableOptions

/// Followers of a sinister power, such as a demon lord or an archdevil.
///
/// ## Parsing
/// The collection of cults in the 5etools data is obtained by parsing ``CultsAndBoons`` and iterating the
/// ``CultsAndBoons/cults`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Cult: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the cult.
    public var name: String

    // MARK: Source

    /// Source identifier this cult comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this cult is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this cult is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this cult is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this cult is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Whether this cult is from a legacy source.
    public var isLegacy: Bool = false

    /// Other sources that the cult comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that reference the cult.
    public var referenceSources: Set<String> = []

    /// Where the cult is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Cult that this is a copy of.
    ///
    /// Set when the cult is decoded as a ``Copy`` of its parent. It is encoded along with every property that was taken
    /// from the parent.
    public var copyOf: UID?

    // MARK: Stats

    /// Type of the cult.
    public var type: CultType?

    // MARK: Entry

    /// What the cult wants.
    public var goal: Entry?

    /// Creatures that are typical members of the cult.
    public var cultists: Entry?

    /// Spells that members of the cult can cast.
    public var signatureSpells: Entry?

    /// Description of the cult, with the traits that its members may have.
    public var entries: [Entry]
}

extension Cult: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .cult
}

extension Cult: EditionStoring {}

public extension Cult {
    /// Type of a cult, for the kind of being that its members follow.
    @RawRepresentableOptions
    struct CultType: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Followers of a demon lord.
        @Option("Demonic") public static var demonic: Self

        /// Followers of an archdevil.
        @Option("Diabolical") public static var diabolical: Self

        /// Followers of an ancient being from beyond the known planes.
        @Option("Elder Evil") public static var elderEvil: Self

        /// Followers of a prince of elemental evil.
        @Option("Elemental") public static var elemental: Self
    }
}
