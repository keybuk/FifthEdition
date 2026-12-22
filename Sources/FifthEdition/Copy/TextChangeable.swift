//
//  TextChangeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

/// A value whose text a copy can change.
///
/// A copy fills the variables in the text it adds before it makes its changes, so a list hands a ``TextChange`` to
/// each item it adds, whatever other changes the item's own ``Changeable/Change`` can describe. A value whose
/// ``Changeable/Change`` is a ``TextChange`` conforms with no more code.
public protocol TextChangeable {
    /// Returns the value with a change made to its text.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    func applying(_ change: TextChange) throws(CopyError) -> Self
}
