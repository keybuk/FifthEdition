//
//  Fluff.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import MemberwiseInit

/// Lore about some content, and images of it.
///
/// Fluff has the name and source of the content it is about, which it is found by. It is of the kind that the content
/// says, so the lore of a ``Creature`` is a `Fluff<Creature>`. See <doc:LoreAndImages> for how to load, find and
/// show it.
///
/// Not much of it helps to win a fight, but it does help to know what is trying to eat you.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Fluff<Content: FluffProviding>: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the content.
    public var name: String

    /// Short name of a subclass, or `nil` for any other content.
    public var shortName: String?

    // MARK: Source

    /// Source identifier the content comes from.
    public var source: String

    /// Fluff that this is a copy of.
    ///
    /// Set when the fluff is decoded as a ``Copy`` of other fluff. It is encoded along with every property that was
    /// taken from that.
    public var copyOf: FluffIdentifier?

    // MARK: Stats

    /// Content that it belongs to, such as the class of a subclass, or `nil` for most content.
    public var parent: UID?

    // MARK: Entry

    /// Lore about the content.
    public var entries: [Entry] = []

    /// Whether the first of the ``entries`` keeps its name when it is the same as that of the content.
    public var preservesName: Bool = false

    // MARK: Media

    /// Images of the content.
    public var images: [Entry.Image] = []
}

extension Fluff: CodableContent {
    /// Kind of content that this is.
    public static var entity: Entity {
        Content.fluffEntity
    }
}

public extension Fluff {
    /// Identifier of the content that the fluff is about.
    var identifier: FluffIdentifier {
        FluffIdentifier(shortName ?? name, parent: parent, source: source)
    }
}
