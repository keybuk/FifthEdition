//
//  Deity.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import MemberwiseInit

/// Deity.
///
/// A god, or something that is worshiped as one.
///
/// Deities of different pantheons may share a name, even in one book, so a deity is identified by its ``identifier``
/// rather than its ``uid``.
///
/// ## Parsing
/// The collection of deities in the 5etools data is obtained by parsing ``Deities`` and iterating the
/// ``Deities/deities`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Deity: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the deity.
    public var name: String

    /// Other names the deity is known by.
    ///
    /// Used for searching.
    public var alias: Set<String> = []

    /// Title of the deity, which follows its name.
    public var title: Title?

    /// Names that worshipers use for the deity, as printed.
    ///
    /// May contain inline markup, see <doc:Markup>.
    public var alternateNames: [String] = []

    // MARK: Source

    /// Source identifier.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this deity is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this deity is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this deity is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this deity is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Whether this deity is from a legacy source.
    public var isLegacy: Bool = false

    /// Sources that add to the deity.
    public var additionalSources: Set<Citation> = []

    /// Where the deity is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Name that other printings of the deity have, when it differs from ``name``.
    public var reprintAlias: String?

    /// Deity that this is a copy of.
    ///
    /// Set when the deity is decoded as a ``Copy`` of its parent. It isn't encoded, because every property that was
    /// taken from the parent is.
    public var copyOf: Identifier?

    /// Deity that this one adds to, with more about it from another source.
    public var extensionOf: Identifier?

    // MARK: Stats

    /// Alignment of the deity.
    public var alignment: Creature.Alignments?

    /// Group within the ``pantheon`` that the deity belongs to.
    ///
    /// May contain inline markup, see <doc:Markup>.
    public var category: String?

    /// Properties that homebrew gives the deity, by name.
    ///
    /// Strings may contain inline markup, see <doc:Markup>.
    public var customProperties: [String: CustomProperty] = [:]

    /// What the deity asks of its worshipers.
    ///
    /// May contain inline markup, see <doc:Markup>.
    public var dogma: String?

    /// Domains that clerics of the deity choose from.
    public var domains: Set<Domain> = []

    /// Weapons that the deity prefers.
    ///
    /// May contain inline markup, see <doc:Markup>.
    public var favoredWeapons: String?

    /// Whether the deity grants its favor as piety.
    public var hasPiety: Bool = false

    /// Pantheon that the deity belongs to.
    public var pantheon: Pantheon

    /// Plane that the deity lives on.
    ///
    /// May contain inline markup, see <doc:Markup>.
    public var plane: String?

    /// What the deity has power over.
    ///
    /// May contain inline markup, see <doc:Markup>.
    public var province: String?

    /// Description of the deity's symbol.
    ///
    /// May contain inline markup, see <doc:Markup>.
    public var symbol: String?

    /// Who usually worships the deity.
    ///
    /// May contain inline markup, see <doc:Markup>.
    public var worshipers: String?

    // MARK: Entry

    /// Description of the deity.
    public var entries: [Entry] = []

    // MARK: Media

    /// Picture of the deity's symbol.
    public var symbolImage: Entry.Image?
}

extension Deity: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .deity
}

public extension Deity {
    /// Title of a deity, such as "God of justice".
    struct Title: Codable, Equatable, Hashable, RawRepresentable, Sendable {
        /// Text of the title.
        public var rawValue: String

        /// Creates a title with the given text.
        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        /// Creates a title with the given text.
        public init(_ rawValue: String) {
            self.init(rawValue: rawValue)
        }
    }
}

extension Deity.Title: ExpressibleByStringLiteral {
    /// Initialize from a string literal.
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}
