//
//  Entry+Attack+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Entry.Attack: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var attack = try applyingToName(change)
        if change.reaches(.entries) {
            attack.attackEntries = try attackEntries.applying(each: change.nested)
            attack.hitEntries = try hitEntries.applying(each: change.nested)
        }
        return attack
    }
}
