//
//  Species+Lineage.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Species.Lineage {
    /// Increases to ability scores that a character of the lineage gains, of which the player chooses one.
    var abilityScoreIncreases: [AbilityScoreIncrease] {
        let abilities = Set(Ability.allCases)
        return switch self {
        case .complete: []
        case .playtest: [
                AbilityScoreIncrease(choice: .init(from: abilities, amounts: [2, 1])),
            ]
        case .ravenloft: [
                AbilityScoreIncrease(choice: .init(from: abilities, amounts: [2, 1])),
                AbilityScoreIncrease(choice: .init(from: abilities, amounts: [1, 1, 1])),
            ]
        }
    }
}

public extension Species {
    /// Increases to ability scores that a character of the species gains, including those of its ``lineage``.
    var printedAbilityScoreIncreases: [AbilityScoreIncrease] {
        guard abilityScoreIncreases.isEmpty, hasLineageRules, let lineage else { return abilityScoreIncreases }
        return lineage.abilityScoreIncreases
    }

    /// Returns the traits of the species, including the languages that its ``lineage`` gives.
    /// - Parameter locale: Locale of the text.
    /// - Returns: Entries to display.
    func printedEntries(locale: Locale = .autoupdatingCurrent) -> [Entry] {
        guard languageProficiencies.isEmpty, hasLineageRules else { return entries }

        return entries + [.entries(.init(
            name: String(localized: "Languages", bundle: .module, locale: locale),
            entries: [.string(String(
                localized: "You can speak, read, and write Common and one other language that you and your DM agree is appropriate for your character.",
                bundle: .module,
                locale: locale,
            ))],
        ))]
    }
}

private extension Species {
    /// Whether the rules of the lineage give a character what the species doesn't.
    ///
    /// The backgrounds of the 2024 rules give what the lineage did, so a species for those has only its own traits.
    var hasLineageRules: Bool {
        switch lineage {
        case .playtest, .ravenloft: edition == .legacy
        case .complete, nil: false
        }
    }
}
