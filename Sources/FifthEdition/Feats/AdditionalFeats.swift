//
//  AdditionalFeats.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Feats given by a species or background.
///
/// Some are given outright, and others are for the player to choose. For example, any one Origin feat:
/// ```swift
/// let feats = AdditionalFeats(choices: [.init(from: [.origin])])
/// ```
///
/// Where the player chooses between different sets of feats there is a value for each of them.
@MemberwiseInit(.public)
public struct AdditionalFeats: Equatable, Hashable, Sendable {
    /// Feats that are given.
    @Init(label: "_")
    public var feats: Set<UID> = []

    /// Feats that the player chooses.
    public var choices: Set<Choice> = []
}

public extension AdditionalFeats {
    /// Choice of feats.
    @MemberwiseInit(.public)
    struct Choice: Equatable, Hashable, Sendable {
        /// Categories to choose from, or empty to choose from all feats.
        public var from: Set<FeatCategory> = []

        /// Number of feats to choose.
        public var count: Int = 1
    }
}
