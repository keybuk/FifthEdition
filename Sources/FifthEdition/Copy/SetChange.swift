//
//  SetChange.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// Change that a copy makes to a set.
///
/// Sets, such as damage resistances and tags, have no order and no names, so only these changes can be made to
/// them.
///
/// ```swift
/// var resistances: Set<Damage> = [.cold]
/// try resistances.apply(.append([.fire]))
/// // [.cold, .fire]
/// ```
public enum SetChange<Element: Hashable>: Equatable, Hashable {
    /// Adds items to the set.
    ///
    /// Adding an item a set already holds leaves the set as it is, so `ifMissing` changes nothing; it is kept so that
    /// a change reads as written.
    case append(_ items: Set<Element>, ifMissing: Bool = false)

    /// Removes items, failing when the set doesn't hold one unless `force` is `true`.
    case remove(_ items: Set<Element>, force: Bool = false)

    /// Removes every item.
    case removeAll

    /// Replaces an item with others, failing when the set doesn't hold it.
    case replace(_ item: Element, with: Set<Element>)

    /// Replaces the only item with others, failing when the set doesn't hold exactly one.
    case replaceOnly(with: Set<Element>)
}

extension SetChange: Sendable where Element: Sendable {}
