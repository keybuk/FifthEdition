//
//  CharacterClassStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

/// View displaying a class's stats.
///
/// A ``CharacterClassStats`` view displays the part of a class before its features: the abilities that matter to it,
/// its hit points and proficiencies, the equipment it starts with, and the rules for gaining it in addition to another.
///
/// Together with ``CharacterClassTable`` and ``CharacterClassEntries`` it makes a complete class:
/// ```swift
/// VStack(alignment: .leading) {
///     CharacterClassStats(characterClass: characterClass)
///     CharacterClassTable(characterClass: characterClass, features: features)
///     CharacterClassEntries(characterClass: characterClass, features: features)
/// }
/// .tint(.statBlock)
/// ```
///
/// The class is displayed in the format of the books of its edition, by ``ModernCharacterClassStats`` or
/// ``LegacyCharacterClassStats``.
///
/// ## Styling
/// Headings use the active ``tint(_:)`` color, which is usually the red of the books:
/// ```swift
/// CharacterClassStats(characterClass: characterClass)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct CharacterClassStats: View {
    /// Class to display.
    private let characterClass: CharacterClass

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a class's stats.
    ///
    /// - Parameters:
    ///   - characterClass: Class to display.
    ///   - edition: Edition whose format to display the class in, or `nil` for the edition inferred from the class.
    public init(characterClass: CharacterClass, edition: Edition? = nil) {
        self.characterClass = characterClass
        self.edition = edition
    }

    public var body: some View {
        switch edition ?? characterClass.edition {
        case .legacy: LegacyCharacterClassStats(characterClass: characterClass)
        case .modern: ModernCharacterClassStats(characterClass: characterClass)
        }
    }
}

#Preview("Inferred (Modern)") {
    let characterClass = CharacterClass(
        name: "Barbarian",
        source: "XPHB",
        primaryAbility: [[.strength]],
        hitDie: .d12,
        savingThrows: [.strength, .constitution],
        startingProficiencies: .init(
            armor: [.category(.light), .category(.medium), .category(.shield)],
            weapons: [.category(.simple), .category(.martial)],
            skills: [.init(choices: [.init(from: [.value(.athletics), .value(.nature), .value(.survival)], count: 2)])],
        ),
        startingEquipment: .init(entries: [
            "{@i Choose A or B:} (A) {@item Greataxe|XPHB}, 4 {@item Handaxe|XPHB|Handaxes}, and 15 GP; or (B) 75 GP",
        ]),
        multiclassing: .init(proficienciesGained: .init(
            armor: [.category(.shield)],
            weapons: [.category(.martial)],
        )),
    )

    ScrollView {
        CharacterClassStats(characterClass: characterClass)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let characterClass = CharacterClass(
        name: "Barbarian",
        source: "PHB",
        hasReprint: true,
        hitDie: .d12,
        savingThrows: [.strength, .constitution],
        startingProficiencies: .init(
            armor: [.category(.light), .category(.medium), .category(.shield)],
            weapons: [.category(.simple), .category(.martial)],
            skills: [.init(choices: [.init(from: [.value(.athletics), .value(.nature), .value(.survival)], count: 2)])],
        ),
        startingEquipment: .init(
            isInAdditionToBackground: true,
            items: ["(a) a {@item greataxe|phb} or (b) any martial melee weapon", "An explorer's pack"],
            goldAlternative: "{@dice 2d4 × 10|2d4 × 10|Starting Gold}",
        ),
        multiclassing: .init(
            requirements: .init(abilities: [.strength: 13]),
            proficienciesGained: .init(
                armor: [.category(.shield)],
                weapons: [.category(.simple), .category(.martial)],
            ),
        ),
    )

    ScrollView {
        CharacterClassStats(characterClass: characterClass)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let characterClass = CharacterClass(
        name: "Barbarian",
        source: "PHB",
        hasReprint: true,
        hitDie: .d12,
        savingThrows: [.strength, .constitution],
        startingProficiencies: .init(
            armor: [.category(.light), .category(.medium), .category(.shield)],
            weapons: [.category(.simple), .category(.martial)],
            skills: [.init(choices: [.init(from: [.value(.athletics), .value(.nature), .value(.survival)], count: 2)])],
        ),
        startingEquipment: .init(
            isInAdditionToBackground: true,
            items: ["(a) a {@item greataxe|phb} or (b) any martial melee weapon", "An explorer's pack"],
            goldAlternative: "{@dice 2d4 × 10|2d4 × 10|Starting Gold}",
        ),
        multiclassing: .init(
            requirements: .init(abilities: [.strength: 13]),
            proficienciesGained: .init(
                armor: [.category(.shield)],
                weapons: [.category(.simple), .category(.martial)],
            ),
        ),
    )

    ScrollView {
        CharacterClassStats(characterClass: characterClass, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let characterClass = CharacterClass(
        name: "Barbarian",
        source: "XPHB",
        primaryAbility: [[.strength]],
        hitDie: .d12,
        savingThrows: [.strength, .constitution],
        startingProficiencies: .init(
            armor: [.category(.light), .category(.medium), .category(.shield)],
            weapons: [.category(.simple), .category(.martial)],
            skills: [.init(choices: [.init(from: [.value(.athletics), .value(.nature), .value(.survival)], count: 2)])],
        ),
        startingEquipment: .init(entries: [
            "{@i Choose A or B:} (A) {@item Greataxe|XPHB}, 4 {@item Handaxe|XPHB|Handaxes}, and 15 GP; or (B) 75 GP",
        ]),
        multiclassing: .init(proficienciesGained: .init(
            armor: [.category(.shield)],
            weapons: [.category(.martial)],
        )),
    )

    ScrollView {
        CharacterClassStats(characterClass: characterClass, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}
