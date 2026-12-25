//
//  EffectDuration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import MemberwiseInit
import RawRepresentableOptions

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
    ///
    /// Homebrew may have ways of its own, whose names read as text after "until", such as "cured".
    @RawRepresentableOptions
    struct Until: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Effect ends when dispelled.
        @Option("dispel") public static var dispelled: Self

        /// Effect ends when triggered.
        @Option("trigger") public static var triggered: Self

        /// Effect ends when discharged.
        @Option("discharge") public static var discharged: Self
    }
}

extension EffectDuration.Until: Comparable {
    /// Ways from homebrew are ordered after the others, by name.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        let end = allCases.count
        return (allCases.firstIndex(of: lhs) ?? end, lhs.rawValue) < (allCases.firstIndex(of: rhs) ?? end, rhs.rawValue)
    }
}

public extension EffectDuration {
    /// Unit of time for a timed effect.
    ///
    /// Homebrew may have units of its own. The options are in order of their length.
    @RawRepresentableOptions
    struct Unit: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Number of turns.
        public static var turn: Self

        /// Number of rounds.
        public static var round: Self

        /// Number of minutes.
        public static var minute: Self

        /// Number of hours.
        public static var hour: Self

        /// Number of days.
        public static var day: Self

        /// Number of weeks.
        public static var week: Self

        /// Number of months.
        public static var month: Self

        /// Number of years.
        public static var year: Self
    }
}

extension EffectDuration.Unit: Comparable {
    /// Units from homebrew are ordered after the others, by name.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        let end = allCases.count
        return (allCases.firstIndex(of: lhs) ?? end, lhs.rawValue) < (allCases.firstIndex(of: rhs) ?? end, rhs.rawValue)
    }
}
