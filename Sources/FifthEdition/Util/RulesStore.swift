//
//  RulesStore.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

/// A type that identifies something the rules describe, such as a ``Condition`` or a ``Disease``.
///
/// The rules text for the identified thing is its nested `Rules` type, and is looked up in a ``RulesStore``.
public protocol RulesIdentifier: Sendable {
    /// Rules text for the identified thing.
    associatedtype Rules: Sendable

    /// Identifier the rules are published under.
    var id: String { get }
}

public extension RulesIdentifier where Self: RawRepresentable, RawValue == String {
    var id: String {
        rawValue
    }
}

/// A type that supplies the rules text for identifiers.
///
/// The library does not load data itself, so an app adopts this protocol to supply rules from wherever it keeps
/// them, for example decoded data files held in memory, or a database. Rules are looked up to be shown in views,
/// so a store is isolated to the main actor and can use a main actor resource such as a SwiftData `mainContext`:
/// ```swift
/// struct DatabaseRulesStore: RulesStore {
///     func rules<Identifier: RulesIdentifier>(for id: Identifier, edition: Edition) -> Identifier.Rules? {
///         // Fetch the rules of type `Identifier.Rules` identified by `id.id`.
///     }
/// }
/// ```
///
/// Set ``RulesContext/shared`` to make a store available to the `rules` property of each identifier.
@MainActor
public protocol RulesStore {
    /// Returns the rules for an identifier in the given edition.
    ///
    /// When rules are published in only one edition, they should be returned for both.
    /// - Parameters:
    ///   - id: Identifier to look up.
    ///   - edition: Edition of the rules to prefer.
    /// - Returns: Rules for `id`, or `nil` if the store has none.
    func rules<Identifier: RulesIdentifier>(for id: Identifier, edition: Edition) -> Identifier.Rules?
}
