//
//  ConditionsAndDiseases+RulesStore.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

extension Condition: RulesIdentifier {}
extension Disease: RulesIdentifier {}
extension Status: RulesIdentifier {}

extension ConditionsAndDiseases: RulesStore {
    /// Returns the rules for an identifier in the given edition.
    ///
    /// - Parameters:
    ///   - id: Identifier to look up.
    ///   - edition: Edition of the rules to prefer.
    /// - Returns: Rules for `id`, or `nil` if `id` is not a condition, disease, or status, or has no rules.
    public func rules<Identifier: RulesIdentifier>(for id: Identifier, edition: Edition) -> Identifier.Rules? {
        switch id {
        case let condition as Condition: rules(for: condition, edition: edition) as? Identifier.Rules
        case let disease as Disease: rules(for: disease, edition: edition) as? Identifier.Rules
        case let status as Status: rules(for: status, edition: edition) as? Identifier.Rules
        default: nil
        }
    }
}
