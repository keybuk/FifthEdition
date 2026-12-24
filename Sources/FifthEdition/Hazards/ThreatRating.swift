//
//  ThreatRating.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// How dangerous a trap or hazard is to characters of some levels.
///
/// For example, one that is deadly to characters of levels 5 to 10:
/// ```swift
/// ThreatRating(.deadly, levels: 5...10)
/// ```
///
/// A danger that is deadly to some characters may be a nuisance to those of higher levels, so it may have several.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct ThreatRating: Equatable, Hashable, Sendable {
    /// How serious the threat is.
    @Init(label: "_")
    public var threat: Threat

    /// Levels of the characters that it is a threat to, or `nil` when it is to all of them.
    public var levels: ClosedRange<Int>?
}

extension ThreatRating: Comparable {
    /// Ratings are ordered by level, with those for every level last, and then from the least serious threat.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs.levels, rhs.levels) {
        case let (lhsLevels?, rhsLevels?) where lhsLevels.lowerBound != rhsLevels.lowerBound:
            lhsLevels.lowerBound < rhsLevels.lowerBound
        case let (lhsLevels?, rhsLevels?) where lhsLevels.upperBound != rhsLevels.upperBound:
            lhsLevels.upperBound < rhsLevels.upperBound
        case (_?, nil): true
        case (nil, _?): false
        default: lhs.threat < rhs.threat
        }
    }
}

public extension ThreatRating {
    /// How serious a threat is.
    ///
    /// Cases are in order, from the least serious.
    enum Threat: String, CaseIterable, Codable, Sendable {
        /// Unlikely to do serious harm.
        case nuisance

        /// Likely to use up some of the characters' resources.
        case setback

        /// Likely to hurt.
        case moderate

        /// Likely to seriously injure, and perhaps kill.
        case dangerous

        /// Likely to kill.
        case deadly
    }
}

extension ThreatRating.Threat: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}
