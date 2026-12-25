//
//  ActivationTime.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import MemberwiseInit
import RawRepresentableOptions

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
    /// Homebrew may have units of its own. The options are in order of the time that they take, followed by those that
    /// don't say.
    @RawRepresentableOptions
    struct Unit: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Takes no time.
        @Option("Free") public static var free: Self

        /// Takes an action.
        public static var action: Self

        /// Takes a Bonus Action.
        @Option("bonus") public static var bonusAction: Self

        /// Takes a Reaction.
        public static var reaction: Self

        /// Takes a number of rounds.
        public static var round: Self

        /// Takes a number of minutes.
        public static var minute: Self

        /// Takes a number of hours.
        public static var hour: Self

        /// Takes a time that varies, as described by the rules text.
        @Option("Varies") public static var varies: Self

        /// Takes a time described by the rules text.
        public static var special: Self
    }
}

extension ActivationTime.Unit: Comparable {
    /// Units from homebrew are ordered after the others, by name.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        let end = allCases.count
        return (allCases.firstIndex(of: lhs) ?? end, lhs.rawValue) < (allCases.firstIndex(of: rhs) ?? end, rhs.rawValue)
    }
}
