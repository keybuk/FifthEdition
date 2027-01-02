//
//  Vehicle+Ship+Component+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension Vehicle.Ship.Component: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed component.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var value = self
        if change.changes(.name) {
            value.name = try name.applying(change.nested)
        }
        if change.changes(.hitPointsNote) {
            value.hitPoints?.note = try hitPoints?.note?.applying(change.nested)
        }
        if change.changes(.locomotion) {
            value.locomotion = try locomotion.applying(each: change.nested)
        }
        if change.changes(.speeds) {
            value.speeds = try speeds.applying(each: change.nested)
        }
        if change.changes(.entries) {
            value.entries = try entries.applying(each: change.nested)
        }
        return value
    }
}

extension Vehicle.Ship.Component: Named {}

extension Vehicle.Ship.Component: TextChangeable {}

extension Vehicle.Ship.Component.Mode: Changeable {
    /// Returns the value with a change made.
    ///
    /// The way that the ship moves identifies the mode, so is left as it is.
    ///
    /// - Parameter change: Change to make.
    /// - Returns: The changed mode.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var value = self
        if change.changes(.entries) {
            value.entries = try entries.applying(each: change.nested)
        }
        return value
    }
}
