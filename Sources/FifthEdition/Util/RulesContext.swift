//
//  RulesContext.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

/// The store and edition used to look up the `rules` property of an identifier.
///
/// Set ``shared`` once the app has its rules available:
/// ```swift
/// RulesContext.shared = RulesContext(store: conditionsAndDiseases, edition: .modern)
///
/// let rules = Condition.blinded.rules
/// ```
///
/// Rules are looked up to be shown in views, so the shared context and the `rules` property are isolated to the
/// main actor.
public struct RulesContext {
    /// Edition of the rules to prefer.
    public var edition: Edition

    /// Store that supplies the rules.
    public var store: any RulesStore

    /// Creates a rules context.
    ///
    /// - Parameters:
    ///   - store: Store that supplies the rules.
    ///   - edition: Edition of the rules to prefer.
    public init(store: any RulesStore, edition: Edition) {
        self.store = store
        self.edition = edition
    }
}

@MainActor
public extension RulesContext {
    /// The context used by the `rules` property of each identifier, or `nil` when no rules are available.
    static var shared: RulesContext?
}

@MainActor
public extension RulesIdentifier {
    /// Rules for this identifier in the edition of the shared context.
    ///
    /// This is `nil` until ``RulesContext/shared`` is set, and when its store has no rules for this identifier.
    var rules: Rules? {
        if let context = RulesContext.shared {
            context.store.rules(for: self, edition: context.edition)
        } else {
            nil
        }
    }

    /// Returns the rules for this identifier in the given edition, from the store of the shared context.
    /// - Parameter edition: Edition of the rules to prefer.
    /// - Returns: Rules for this identifier, or `nil` if none is available.
    func rules(edition: Edition) -> Rules? {
        RulesContext.shared?.store.rules(for: self, edition: edition)
    }
}
