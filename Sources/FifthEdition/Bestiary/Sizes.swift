//
//  Sizes.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

import MemberwiseInit

/// Size of a creature or object, or the sizes it can be chosen from.
///
/// A creature's size determines the area on a map that it effectively controls in combat and the area it needs to fight
/// effectively.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Sizes: Equatable, Hashable, Sendable {
    /// One or more sizes the creature may have.
    @Init(label: "_")
    public var sizes: Set<Size>

    /// Human-readable text appended to ``sizes``.
    ///
    /// Typically used to provide human-readable text for choosing between multiple sizes in ``sizes``. May contain
    /// inline markup, see <doc:Markup>.
    public var note: String?

    /// Initialize a creature's size.
    /// - Parameters:
    ///   - size: The creature's size.
    ///   - note: Human-readable text appended to ``sizes``.
    public init(_ size: Size,
                note: String? = nil)
    {
        self.init([size], note: note)
    }
}

extension Sizes: ExpressibleByArrayLiteral {
    /// Initialize ``sizes`` from an array literal.
    public init(arrayLiteral elements: Size...) {
        self.init(Set(elements))
    }
}
