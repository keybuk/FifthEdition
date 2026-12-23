//
//  ActivationTime.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import MemberwiseInit

/// Time taken to activate something, such as casting a spell.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct ActivationTime: Equatable, Hashable, Sendable {
    /// Unit of time.
    @Init(label: "_")
    public var unit: Unit

    /// Number of units, e.g. `10` minutes.
    public var number: Int?

    /// Condition for the activation, e.g. the trigger of a reaction.
    public var condition: String?

    /// Note about the activation.
    public var note: String?
}

extension ActivationTime: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        if lhs.unit != rhs.unit {
            lhs.unit < rhs.unit
        } else if lhs.number != rhs.number {
            lhs.number.map { number in rhs.number.map { number < $0 } ?? false } ?? true
        } else if lhs.condition != rhs.condition {
            lhs.condition.map { condition in rhs.condition.map { condition < $0 } ?? false } ?? true
        } else if lhs.note != rhs.note {
            lhs.note.map { note in rhs.note.map { note < $0 } ?? false } ?? true
        } else {
            false
        }
    }
}

public extension ActivationTime {
    /// Unit of activation time.
    ///
    /// The units are in order of the time that they take, followed by those that don't say.
    enum Unit: String, CaseIterable, Codable, Sendable {
        /// Takes no time.
        case free = "Free"

        /// Takes an action.
        case action

        /// Takes a Bonus Action.
        case bonusAction = "bonus"

        /// Takes a Reaction.
        case reaction

        /// Takes a number of rounds.
        case round

        /// Takes a number of minutes.
        case minute

        /// Takes a number of hours.
        case hour

        /// Takes a time that varies, as described by the rules text.
        case varies = "Varies"

        /// Takes a time described by the rules text.
        case special
    }
}

extension ActivationTime.Unit: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}
