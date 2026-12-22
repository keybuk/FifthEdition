//
//  SetChange.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// Change that a copy makes to a set.
///
/// Sets, such as damage resistances and tags, have no order and no names, so only these changes can be written for
/// them.
///
/// ```swift
/// var resistances: Set<Damage> = [.cold]
/// try resistances.apply(.append([.fire]))
/// // [.cold, .fire]
/// ```
///
/// ## Format
/// Each change is a JSON object whose `mode` names it, or the string `"remove"`:
///
/// | Mode | Case |
/// | --- | --- |
/// | `appendArr` | ``append(_:ifMissing:)`` |
/// | `appendIfNotExistsArr` | ``append(_:ifMissing:)``, if missing |
/// | `removeArr` with `items` | ``remove(_:force:)`` |
/// | `"remove"` | ``removeAll`` |
///
/// `items` may be a single value or an array.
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
}

extension SetChange: Sendable where Element: Sendable {}
