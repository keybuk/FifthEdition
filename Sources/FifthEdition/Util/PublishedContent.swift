//
//  PublishedContent.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

/// Common properties of content published in a source book or adventure.
///
/// Each creature, spell, item, or other piece of game content has a name, and comes from a page of a source. It may
/// also be present in the System Reference Document or Basic Rules, and may be reprinted in a later source.
///
/// Not every kind of content has every property in the 5etools schema; they are provided regardless, so that all
/// content can be handled in the same way.
public protocol PublishedContent: Equatable, Hashable, Sendable {
    /// Kind of content that this is.
    static var entity: Entity { get }

    /// Name of the content.
    var name: String { get set }

    /// Source identifier this content comes from.
    var source: String { get set }

    /// Page number in ``source``.
    var page: Page? { get set }

    /// Whether this content is present in SRD 5.1
    var srd: Reference? { get set }

    /// Whether this content is present in SRD 5.2
    var srd52: Reference? { get set }

    /// Whether this content is present in 5e/2014 Basic Rules.
    var basicRules: Reference? { get set }

    /// Whether this content is present in 5.5e/2024 Basic Rules
    var basicRules2024: Reference? { get set }

    /// Where the content is reprinted.
    var reprintedAs: Set<Reprint> { get set }

    /// Edition of the rules this content belongs to.
    var edition: Edition { get }
}

public extension PublishedContent {
    /// Edition of the rules this content belongs to.
    ///
    /// The edition is inferred for content that doesn't say. Content that has been reprinted belongs to the
    /// ``Edition/legacy`` rules, and content that has not, including the content that reprints it, to the
    /// ``Edition/modern`` rules.
    var edition: Edition {
        if reprintedAs.isEmpty { .modern } else { .legacy }
    }
}

extension Creature: PublishedContent {}

public extension PublishedContent {
    /// Identifier used to refer to this content.
    var uid: UID {
        UID(name, source: source)
    }
}
