//
//  CopyError.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// Error making a change that a copy describes.
public enum CopyError: Error, Equatable, Hashable, Sendable {
    // Each case is one that 5etools also fails on.

    /// A change to an identifier leaves a string that isn't one.
    case invalidIdentifier(String)

    /// A regular expression is not valid.
    case invalidPattern(String)

    /// A `<$variable$>` names an ability that does not exist, or its arithmetic is not valid.
    case invalidVariable(String)

    /// A change finds no item at an index of a list.
    case missingIndex(Int)

    /// A change finds an item missing from a list, and isn't forced.
    case missingItem

    /// A change finds no item with a name, or whose name matches a pattern, in a list.
    case missingName(String)
}
