//
//  InlineFluff.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

/// Lore and images that content holds itself, rather than in the fluff of its container.
///
/// Most of it is in homebrew. Some published subclasses have only a reference to the fluff of another.
struct InlineFluff: Equatable, Hashable, Sendable {
    /// Lore about the content.
    var entries: [Entry]

    /// Images of the content.
    var images: [Entry.Image]

    /// Other fluff to use in place of the ``entries``, the ``images``, or both, when it has them.
    var replacement: FluffIdentifier?

    /// Other fluff to add to the end of the rest.
    var addition: FluffIdentifier?
}
