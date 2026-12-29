//
//  FeatureProgression.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Features that a character gains, from a type that the player chooses among.
///
/// For example, a feat that teaches two maneuvers:
/// ```swift
/// FeatureProgression<OptionalFeatureType>("Maneuvers", types: [.battleMasterManeuver], gains: .immediately(2))
/// ```
///
/// The features are optional features with an ``OptionalFeatureType``, or feats with a ``FeatCategory``.
@MemberwiseInit(.public)
public struct FeatureProgression<FeatureType: FeatureProgressionType>: Equatable, Hashable, Sendable {
    /// Name of the features.
    @Init(label: "_")
    public var name: String

    /// Types of feature that the player chooses from.
    public var types: Set<FeatureType>

    /// Number of features gained, and when.
    public var gains: Gains

    /// Features that the character must choose at each level, as some of those they gain.
    public var required: [Int: Set<UID>] = [:]
}

public extension FeatureProgression {
    /// Number of features that a character gains, and when.
    enum Gains: Equatable, Hashable, Sendable {
        /// Number gained on reaching each level.
        case atLevels([Int: Int])

        /// Number gained as soon as the character has whatever gives them.
        case immediately(Int)

        /// Number known in total at each level from 1.
        case total([Int])
    }
}
