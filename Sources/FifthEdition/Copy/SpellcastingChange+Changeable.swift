//
//  SpellcastingChange+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension SpellcastingChange: Changeable {
    /// Returns the value with a change made.
    ///
    /// A change to the text of a spellcasting change reaches the text change it holds; spells hold no variables, so
    /// the spell changes stay as they are.
    ///
    /// - Parameter change: Change to make.
    /// - Returns: The changed description.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        if case let .text(textChange) = self { try .text(textChange.applying(change)) } else { self }
    }
}

extension SpellcastingChange: TextChangeable {}
