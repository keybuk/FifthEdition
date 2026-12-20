//
//  Status.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

import RawRepresentableOptions

/// Status affecting a creature.
///
/// A status is a game state that is not formally a condition, such as being surprised or concentrating.
@RawRepresentableOptions
public struct Status: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Reduced to half its hit points or fewer.
    public static var bloodied: Self

    /// Concentrating on a spell or other effect.
    public static var concentration: Self

    /// Caught unaware at the start of combat.
    public static var surprised: Self
}
