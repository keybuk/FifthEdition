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
    public func rules<Identifier: RulesIdentifier>(for id: Identifier, edition: Edition) -> Identifier.Rules? {
        switch id {
        case let condition as Condition: rules(for: condition, edition: edition) as? Identifier.Rules
        case let disease as Disease: rules(for: disease, edition: edition) as? Identifier.Rules
        case let status as Status: rules(for: status, edition: edition) as? Identifier.Rules
        default: nil
        }
    }
}
