//
//  EffectDuration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import MemberwiseInit

/// Duration of an effect, such as a spell.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct EffectDuration: Equatable, Hashable, Sendable {
    /// How long the effect lasts.
    @Init(label: "_")
    public var length: Length

    /// Whether the effect requires concentration.
    public var isConcentration: Bool = false

    /// Condition on the duration.
    public var condition: String?
}

extension EffectDuration: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        if lhs.length != rhs.length {
            lhs.length < rhs.length
        } else if lhs.isConcentration != rhs.isConcentration {
            rhs.isConcentration
        } else if lhs.condition != rhs.condition {
            lhs.condition.map { condition in rhs.condition.map { condition < $0 } ?? false } ?? true
        } else {
            false
        }
    }
}

public extension EffectDuration {
    /// How long an effect lasts.
    enum Length: Equatable, Hashable, Sendable {
        /// Effect is instantaneous.
        case instant

        /// Effect lasts for a number of units of time.
        ///
        /// The range is `10...10` for an effect that lasts 10 minutes, and `0...10` for one that lasts up to 10
        /// minutes.
        case timed(ClosedRange<Int>, Unit)

        /// Effect lasts until it is ended in one of the given ways.
        case until(Set<Until>)

        /// Effect lasts forever.
        case permanent

        /// Effect has a duration described by the spell.
        case special
    }
}

extension EffectDuration.Length: Comparable {
    /// Lengths are ordered from the shortest to the longest, with a timed length compared by its unit before its
    /// range.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case (.instant, .instant): false
        case (.instant, _): true
        case (_, .instant): false
        case let (.timed(lhsRange, lhsUnit), .timed(rhsRange, rhsUnit)):
            if lhsUnit != rhsUnit {
                lhsUnit < rhsUnit
            } else {
                (lhsRange.upperBound, lhsRange.lowerBound) < (rhsRange.upperBound, rhsRange.lowerBound)
            }
        case (.timed, _): true
        case (_, .timed): false
        case let (.until(lhsUntil), .until(rhsUntil)):
            lhsUntil.sorted().lexicographicallyPrecedes(rhsUntil.sorted())
        case (.until, _): true
        case (_, .until): false
        case (.permanent, .permanent): false
        case (.permanent, _): true
        case (_, .permanent): false
        case (.special, .special): false
        }
    }
}

public extension EffectDuration {
    /// Way in which an effect that would otherwise be permanent ends.
    enum Until: String, CaseIterable, Codable, Sendable {
        /// Effect ends when dispelled.
        case dispelled = "dispel"

        /// Effect ends when triggered.
        case triggered = "trigger"

        /// Effect ends when discharged.
        case discharged = "discharge"
    }
}

extension EffectDuration.Until: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}

public extension EffectDuration {
    /// Unit of time for a timed effect.
    enum Unit: String, CaseIterable, Codable, Sendable {
        /// Number of turns.
        case turn

        /// Number of rounds.
        case round

        /// Number of minutes.
        case minute

        /// Number of hours.
        case hour

        /// Number of days.
        case day

        /// Number of weeks.
        case week

        /// Number of months.
        case month

        /// Number of years.
        case year
    }
}

extension EffectDuration.Unit: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}
