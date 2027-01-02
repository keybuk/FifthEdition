//
//  FluffProviding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

/// Content that may have fluff, which is lore about it and images of it.
///
/// Fluff isn't needed to use the content, so it is kept apart from it. The content says only whether there is any, with
/// ``hasFluff`` and ``hasFluffImages``, and has the ``fluffIdentifiers`` to find it by. See <doc:LoreAndImages> for
/// more.
public protocol FluffProviding: CodableContent {
    /// Kind of content that the fluff is.
    static var fluffEntity: Entity { get }

    /// Whether there is lore about the content.
    ///
    /// That may be lore about what it is a version of, so look for it by each of the ``fluffIdentifiers``.
    var hasFluff: Bool { get set }

    /// Whether there are images of the content.
    ///
    /// Those may be images of what it is a version of, so look for them by each of the ``fluffIdentifiers``.
    var hasFluffImages: Bool { get set }

    /// Identifiers to find the fluff of the content by, in order of preference.
    var fluffIdentifiers: [FluffIdentifier] { get }
}

public extension FluffProviding {
    /// Identifiers to find the fluff of the content by, in order of preference.
    var fluffIdentifiers: [FluffIdentifier] {
        [FluffIdentifier(name, source: source)]
    }
}
