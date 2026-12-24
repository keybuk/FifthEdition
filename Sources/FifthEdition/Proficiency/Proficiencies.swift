//
//  Proficiencies.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Proficiencies given by a species, background, feat, or class.
///
/// Some are given outright, and others are for the player to choose. For example, proficiency in Stealth, and in one of
/// Arcana and History:
/// ```swift
/// let proficiencies = Proficiencies<Skill>(
///     [.stealth],
///     choices: [.init(from: [.value(.arcana), .value(.history)])],
/// )
/// ```
///
/// Where the player chooses between different sets of proficiencies there is a value for each of them.
@MemberwiseInit(.public)
public struct Proficiencies<Value: ProficiencyValue>: Equatable, Hashable, Sendable {
    /// Proficiencies that are given.
    @Init(label: "_")
    public var values: Set<Value> = []

    /// Proficiencies that the player chooses.
    public var choices: Set<Choice> = []
}

public extension Proficiencies {
    /// Choice of proficiencies.
    @MemberwiseInit(.public)
    struct Choice: Equatable, Hashable, Sendable {
        /// Proficiencies to choose from.
        public var from: Set<Option>

        /// Number of proficiencies to choose.
        public var count: Int = 1
    }
}

public extension Proficiencies {
    /// Proficiency, or group of them, that the player may choose.
    enum Option: Equatable, Hashable, Sendable {
        /// Any proficiency in a group, such as any artisan's tools.
        case group(Value.ProficiencyGroup)

        /// Proficiency on its own.
        case value(Value)
    }
}
