//
//  ListChange.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// Change that a copy makes to a list.
///
/// The items of a change have the type of the elements of the list it changes, and a change to some elements holds
/// a change of their own type, so a text change to a list of actions is
/// `ListChange<Creature.Action>.each(.replace(...))`.
///
/// ```swift
/// var languages = ["Common", "Goblin"]
/// try languages.apply(.append(["Sylvan"]))
/// // ["Common", "Goblin", "Sylvan"]
/// ```
///
/// ## Format
/// Each change is a JSON object whose `mode` names it, or the string `"remove"`:
///
/// | Mode | Case |
/// | --- | --- |
/// | `appendArr` | ``append(_:ifMissing:)`` |
/// | `appendIfNotExistsArr` | ``append(_:ifMissing:)``, if missing |
/// | `insertArr` | ``insert(_:at:)``, where index `-1` is the end of the list |
/// | `prependArr` | ``insert(_:at:)``, at index `0` |
/// | `removeArr` with `items` | ``remove(_:force:)`` |
/// | `removeArr` with `names` | ``removeNamed(_:force:)`` |
/// | `renameArr` | ``rename(_:)`` |
/// | `replaceArr` | ``replace(_:with:orAppend:)`` |
/// | `replaceOrAppendArr` | ``replace(_:with:orAppend:)``, or append |
/// | `replaceName`, `replaceTxt`, `scalarAddDc`, `scalarAddHit` | ``each(_:)`` |
/// | `"remove"` | ``removeAll`` |
///
/// `items`, `names` and `renames` may each be a single value or an array. A target is a name, or an object holding an
/// `index`, or a `regex` with its `flags`.
public enum ListChange<Element: Changeable & Named & Equatable & Hashable>: Equatable, Hashable {
    /// Adds items to the end of the list, leaving out those it already holds when `ifMissing` is `true`.
    case append(_ items: [Element], ifMissing: Bool = false)

    /// Makes a change to the item that a target finds.
    case change(_ target: Target, _ change: Element.Change)

    /// Makes a change to each item.
    case each(Element.Change)

    /// Inserts items before the item at an index, or at the end of the list when the index is `-1`.
    case insert(_ items: [Element], at: Int)

    /// Removes items, failing when the list doesn't hold one unless `force` is `true`.
    case remove(_ items: [Element], force: Bool = false)

    /// Removes every item.
    case removeAll

    /// Removes the items with names, failing when the list holds none with one unless `force` is `true`.
    case removeNamed(_ names: [String], force: Bool = false)

    /// Renames items, keyed by their current name.
    case rename([String: String])

    /// Replaces the item that a target finds with other items, or adds them to the end of the list when the target
    /// finds nothing and `orAppend` is `true`.
    case replace(_ target: Target, with: [Element], orAppend: Bool = false)
}

extension ListChange: Sendable where Element: Sendable, Element.Change: Sendable {}

public extension ListChange {
    /// Way in which a change finds an item of a list.
    enum Target: Equatable, Hashable, Sendable {
        /// Item at an index.
        case index(Int)

        /// First item whose name a pattern matches.
        case matching(TextPattern)

        /// First item with a name.
        case named(String)
    }
}
