//
//  Deck+CardReference+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension Deck.CardReference: Named {
    /// Name of the card.
    public var name: String {
        get { identifier.name }
        set { identifier.name = newValue }
    }
}

extension Deck.CardReference: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed card.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var value = self
        if change.changes(.name) {
            value.name = try name.applying(change.nested)
        }
        return value
    }
}

extension Deck.CardReference: TextChangeable {}
