//
//  Rule.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import MemberwiseInit

/// Rule of the game, as published in a source book.
///
/// The 5etools schema names these "variant rules", but they include the core rules of the game as well as the
/// optional and variant rules; ``type`` distinguishes between them.
///
/// ## Parsing
/// The collection of rules in the 5etools data is obtained by parsing ``Rules`` and iterating the
/// ``Rules/rules`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Rule: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the rule.
    public var name: String

    // MARK: Source

    /// Source identifier this rule comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this rule is present in SRD 5.1
    public var srd: Reference?

    /// Whether this rule is present in SRD 5.2
    public var srd52: Reference?

    /// Whether this rule is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this rule is present in 5.5e/2024 Basic Rules
    public var basicRules2024: Reference?

    /// Whether this rule is from a legacy source.
    public var isLegacy: Bool = false

    /// Other sources that the rule comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that provide additional information about the rule.
    public var additionalSources: Set<Citation> = []

    /// Sources that reference the rule.
    public var referenceSources: Set<String> = []

    /// Where the rule is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    // MARK: Stats

    /// Type of rule.
    public var type: RuleType?

    // MARK: Entry

    /// Type of entry that ``entries`` should be rendered within.
    public var entryType: Entry.EntryType?

    /// Rules text.
    public var entries: [Entry]
}

extension Rule: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .rule
}

extension Rule: EditionStoring {}

public extension Rule {
    /// Type of rule.
    enum RuleType: String, CaseIterable, Codable, Sendable {
        /// Core rule of the game.
        case core = "C"

        /// Optional rule.
        case optional = "O"

        /// Variant of a core rule.
        case variant = "V"

        /// Variant of an optional rule.
        case variantOptional = "VO"

        /// Variant of a variant rule.
        case variantVariant = "VV"
    }
}
