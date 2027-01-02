//
//  Vehicle+Station+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension Vehicle.Station: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed station.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var value = self
        if change.changes(.name) {
            value.name = try name.applying(change.nested)
        }
        if change.changes(.entries) {
            value.entries = try entries.applying(each: change.nested)
            value.actions = try actions.applying(each: change.nested)
        }
        return value
    }
}

extension Vehicle.Station: Named {}

extension Vehicle.Station: TextChangeable {}
