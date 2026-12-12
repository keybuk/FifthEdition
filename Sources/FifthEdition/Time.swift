//
//  Time.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import MemberwiseInit

/// Time taken to activate something, such as casting a spell.
@MemberwiseInit(.public, _optionalsDefaultNil: true)
public struct ActivationTime: Codable, Equatable, Hashable, Sendable {
    public enum Unit: String, CaseIterable, Codable, Sendable {
        case action
        case bonusAction = "bonus"
        case reaction
        case round
        case minute
        case hour
        case special
    }

    @Init(label: "_")
    public var unit: Unit

    /// Number of units, e.g. `10` minutes.
    public var number: Int?

    /// Condition for the activation, e.g. the trigger of a reaction.
    public var condition: String?

    public var note: String?
}

/// Duration of an effect, such as a spell.
@MemberwiseInit(.public, _optionalsDefaultNil: true)
public struct EffectDuration: Codable, Equatable, Hashable, Sendable {
    public enum DurationType: String, CaseIterable, Codable, Sendable {
        case instant
        case timed
        case permanent
        case special
    }

    /// Amount of time for a ``DurationType/timed`` duration.
    @MemberwiseInit(.public, _optionalsDefaultNil: true)
    public struct Amount: Codable, Equatable, Hashable, Sendable {
        public enum Unit: String, CaseIterable, Codable, Sendable {
            case turn
            case round
            case minute
            case hour
            case day
            case week
            case month
            case year
        }

        @Init(label: "_")
        public var unit: Unit

        public var amount: Int?

        /// Whether the duration is "up to" the amount.
        public var upTo: Bool?
    }

    /// Ways in which a ``DurationType/permanent`` effect ends.
    public enum End: String, CaseIterable, Codable, Sendable {
        case dispel
        case trigger
        case discharge
    }

    @Init(label: "_")
    public var type: DurationType

    public var duration: Amount?

    /// Whether the effect requires concentration.
    public var isConcentration: Bool?

    public var ends: [End]?

    public var condition: String?
}
