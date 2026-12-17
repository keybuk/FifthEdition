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
    private enum Options: String {
        /// Reduced to half its hit points or fewer.
        case bloodied

        /// Concentrating on a spell or other effect.
        case concentration

        /// Caught unaware at the start of combat.
        case surprised
    }
}
