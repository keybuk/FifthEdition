//
//  CharacterClass+Feature+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension CharacterClass.Feature: Named {
    /// Name of the feature.
    public var name: String {
        get { identifier.name }
        set { identifier.name = newValue }
    }
}

extension CharacterClass.Feature: Changeable {
    /// Returns the value with a change made to its ``identifier``.
    /// - Parameter change: Change to make.
    /// - Returns: The changed feature.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var value = self
        try value.identifier.apply(change)
        return value
    }
}

extension CharacterClass.Feature: TextChangeable {}
