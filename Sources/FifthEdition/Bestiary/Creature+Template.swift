//
//  Creature+Template.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

public extension Creature {
    /// Returns whether the creature meets the prerequisite of a template.
    ///
    /// The creature meets it when every size and type it can be is one the prerequisite allows, each ability that the
    /// prerequisite names has a score in its range, and its challenge rating is in range. A special ability score or
    /// challenge rating meets no range, since special challenge ratings sort after the numbered ones.
    ///
    /// ```swift
    /// let awakened = CreatureTemplate("Awakened", source: "PHB", prerequisite: CreatureTemplate.Prerequisite(
    ///     size: .tiny ... .huge,
    ///     types: [.beast, .plant],
    ///     abilities: [.intelligence: 1 ... 3],
    /// ))
    ///
    /// brownBear.meets(awakened.prerequisite)  // true
    /// goblin.meets(awakened.prerequisite)     // false
    /// ```
    ///
    /// - Parameter prerequisite: Prerequisite of a template.
    /// - Returns: `true` when the creature meets it.
    func meets(_ prerequisite: CreatureTemplate.Prerequisite) -> Bool {
        if let range = prerequisite.size, size.sizes.isEmpty || !size.sizes.allSatisfy(range.contains) {
            return false
        }
        if !prerequisite.types.isEmpty, type.types.isEmpty || !type.types.isSubset(of: prerequisite.types) {
            return false
        }
        for (ability, range) in prerequisite.abilities {
            guard case let .score(score) = abilities[ability], range.contains(score) else {
                return false
            }
        }
        if let range = prerequisite.challengeRating {
            guard let challengeRating, range.contains(challengeRating) else {
                return false
            }
        }
        return true
    }
}
