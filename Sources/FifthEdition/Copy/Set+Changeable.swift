//
//  Set+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Set: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed set.
    /// - Throws: ``CopyError/missingItem`` when a change removes an item the set doesn't hold, and isn't forced, or
    ///   replaces one that it doesn't hold.
    public func applying(_ change: SetChange<Element>) throws(CopyError) -> Self {
        var set = self
        try set.apply(change)
        return set
    }

    /// Makes a change to the value.
    ///
    /// ```swift
    /// var resistances: Set<Damage> = [.cold, .fire]
    /// try resistances.apply(.remove([.fire]))
    /// // [.cold]
    /// ```
    ///
    /// - Parameter change: Change to make.
    /// - Throws: ``CopyError/missingItem`` when a change removes an item the set doesn't hold, and isn't forced, or
    ///   replaces one that it doesn't hold, leaving the set as it was.
    public mutating func apply(_ change: SetChange<Element>) throws(CopyError) {
        switch change {
        case let .append(items, _):
            formUnion(items)
        case let .remove(items, force):
            guard force || isSuperset(of: items) else { throw .missingItem }
            subtract(items)
        case .removeAll:
            removeAll()
        case let .replace(item, items):
            guard remove(item) != nil else { throw .missingItem }
            formUnion(items)
        case let .replaceOnly(items):
            guard count == 1 else { throw .missingItem }
            self = items
        }
    }
}
