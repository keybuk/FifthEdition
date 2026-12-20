//
//  ConditionsAndDiseases+Rules.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

public extension ConditionsAndDiseases {
    /// Returns the rules for a condition in the given edition.
    ///
    /// Rules that have been reprinted belong to the ``Edition/legacy`` rules, and the rules that reprint them to the
    /// ``Edition/modern`` rules. When rules are published only once for the condition, they are returned for both.
    /// - Parameters:
    ///   - condition: Condition to look up.
    ///   - edition: Edition of the rules to prefer.
    /// - Returns: Rules for `condition`, or `nil` if none are published.
    func rules(for condition: Condition, edition: Edition) -> Condition.Rules? {
        self.condition.first(named: condition.rawValue, edition: edition)
    }

    /// Returns the rules for a disease in the given edition.
    ///
    /// Rules that have been reprinted belong to the ``Edition/legacy`` rules, and the rules that reprint them to the
    /// ``Edition/modern`` rules. When rules are published only once for the disease, they are returned for both.
    /// - Parameters:
    ///   - disease: Disease to look up.
    ///   - edition: Edition of the rules to prefer.
    /// - Returns: Rules for `disease`, or `nil` if none are published.
    func rules(for disease: Disease, edition: Edition) -> Disease.Rules? {
        self.disease.first(named: disease.rawValue, edition: edition)
    }

    /// Returns the rules for a status in the given edition.
    ///
    /// Rules that have been reprinted belong to the ``Edition/legacy`` rules, and the rules that reprint them to the
    /// ``Edition/modern`` rules. When rules are published only once for the status, they are returned for both.
    /// - Parameters:
    ///   - status: Status to look up.
    ///   - edition: Edition of the rules to prefer.
    /// - Returns: Rules for `status`, or `nil` if none are published.
    func rules(for status: Status, edition: Edition) -> Status.Rules? {
        self.status.first(named: status.rawValue, edition: edition)
    }
}
