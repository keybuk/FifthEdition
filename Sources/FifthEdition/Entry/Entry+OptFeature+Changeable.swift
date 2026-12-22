//
//  Entry+OptFeature+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Entry.OptFeature: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var optFeature = try applyingToName(change)
        if change.reaches(.entries) {
            if let prerequisite {
                optFeature.prerequisite = try prerequisite.applying(change.nested)
            }
            optFeature.entries = try entries.applying(each: change.nested)
        }
        return optFeature
    }
}
