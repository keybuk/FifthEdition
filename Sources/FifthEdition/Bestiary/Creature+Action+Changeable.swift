//
//  Creature+Action+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension Creature.Action: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed action.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var value = self
        if change.reaches(.name) {
            value.name = try name.applying(change.nested)
        }
        if change.reaches(.entries) {
            value.entries = try entries.applying(each: change.nested)
        }
        return value
    }
}
