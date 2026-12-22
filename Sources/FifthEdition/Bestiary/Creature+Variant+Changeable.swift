//
//  Creature+Variant+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension Creature.Variant: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed variant, whose entry takes the change.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var value = self
        value.entry = try entry.applying(change)
        return value
    }
}

extension Creature.Variant: TextChangeable {}
