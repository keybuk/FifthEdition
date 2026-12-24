//
//  AbilityScoreIncrease.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Increase to ability scores, given by a species, background, or feat.
///
/// An increase is to particular abilities, or to those that the player chooses, or both. For example, a half-elf
/// increases Charisma by 2, and two other abilities of the player's choice by 1:
/// ```swift
/// let increase = AbilityScoreIncrease(
///     [.charisma: 2],
///     choice: .init(from: [.strength, .dexterity, .constitution, .intelligence, .wisdom], amounts: [1, 1]),
/// )
/// ```
///
/// Where the player chooses between different increases there is a value for each of them.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct AbilityScoreIncrease: Equatable, Hashable, Sendable {
    /// Amount that each ability score increases by, which is negative for one that decreases.
    @Init(label: "_")
    public var abilities: [Ability: Int] = [:]

    /// Increases to abilities that the player chooses.
    public var choice: Choice?

    /// Score that the increase can't take an ability past, or `nil` for the usual 20.
    public var maximum: Int?

    /// Whether the increase is left out when the content is printed, because its text already says it.
    public var isHidden: Bool = false
}

public extension AbilityScoreIncrease {
    /// Choice of abilities to increase the scores of.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Choice: Equatable, Hashable, Sendable {
        /// Abilities to choose from.
        public var from: Set<Ability>

        /// Amount that the score of each chosen ability increases by, with a different ability chosen for each.
        public var amounts: [Int] = [1]

        /// Text that describes the increase, in place of its usual wording.
        ///
        /// May contain inline markup, see <doc:Markup>.
        public var text: String?
    }
}
