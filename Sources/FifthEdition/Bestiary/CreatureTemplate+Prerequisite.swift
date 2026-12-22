//
//  CreatureTemplate+Prerequisite.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import MemberwiseInit

public extension CreatureTemplate {
    /// Creatures that a template suits, as the book describes them.
    ///
    /// A creature meets the prerequisite when it meets every part that is given; ``Creature/meets(_:)`` checks it.
    ///
    /// ```swift
    /// let prerequisite = CreatureTemplate.Prerequisite(
    ///     size: .tiny ... .huge,
    ///     types: [.beast, .plant],
    ///     abilities: [.intelligence: 1 ... 3],
    /// )
    /// bear.meets(prerequisite)  // true
    /// ```
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Prerequisite: Equatable, Hashable, Sendable {
        /// Sizes of creature, or `nil` for any size.
        public var size: ClosedRange<Size>?

        /// Types of creature, or empty for any type.
        public var types: Set<CreatureType> = []

        /// Scores of each ability, with no entry for an ability that may have any score.
        public var abilities: [Ability: ClosedRange<Int>] = [:]

        /// Challenge ratings, or `nil` for any challenge rating.
        public var challengeRating: ClosedRange<ChallengeRating>?
    }
}
