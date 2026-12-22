//
//  Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// A value that a copy can change.
///
/// Each type picks the description of a change that fits it, and a container's description can hold a change for its
/// elements, so changes nest the way the values do: a change to a list of actions can hold a ``TextChange`` that each
/// action passes on to its entries, and they to their strings.
///
/// ```swift
/// var text = "The wolf bites."
/// try text.apply(.replace(Replacement("wolf", replacement: "dog")))
/// // "The dog bites."
/// ```
public protocol Changeable {
    /// Description of a change to a value of this type.
    associatedtype Change: Equatable, Hashable

    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    func applying(_ change: Change) throws(CopyError) -> Self

    /// Makes a change to the value.
    /// - Parameter change: Change to make.
    /// - Throws: ``CopyError`` when the change can't be made, leaving the value as it was.
    mutating func apply(_ change: Change) throws(CopyError)
}

public extension Changeable {
    /// Makes a change to the value.
    /// - Parameter change: Change to make.
    /// - Throws: ``CopyError`` when the change can't be made, leaving the value as it was.
    mutating func apply(_ change: Change) throws(CopyError) {
        self = try applying(change)
    }
}
