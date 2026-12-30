//
//  CharacterClassMulticlassing.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

/// View displaying the rules for gaining a class in addition to another, in the stats of the class.
///
/// There is no view for a class that doesn't have any.
struct CharacterClassMulticlassing: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Class to display the rules of.
    private let characterClass: CharacterClass

    /// Edition whose format to display the rules in.
    private let edition: Edition

    /// Creates a view displaying the rules for gaining a class in addition to another.
    /// - Parameters:
    ///   - characterClass: Class to display the rules of.
    ///   - edition: Edition whose format to display the rules in.
    init(_ characterClass: CharacterClass, edition: Edition) {
        self.characterClass = characterClass
        self.edition = edition
    }

    var body: some View {
        if let multiclassing = characterClass.multiclassing,
           multiclassing != .init() || !characterClass.primaryAbility.isEmpty
        {
            StatSection("Multiclassing") {
                // Classes with a primary ability all have the same requirements.
                if !characterClass.primaryAbility.isEmpty {
                    Text(
                        "To qualify for a new class, you must have a score of at least 13 in the primary ability of the new class and your current classes.",
                        bundle: .module,
                    )
                    .padding(.bottom, 8)
                } else if let requirements = multiclassing.requirements {
                    CharacterClassRequirements(requirements)
                }

                if let requirements = multiclassing.otherRequirements {
                    Stat("Other Prerequisites:", "\(markup: requirements, style: markupStyle, locale: locale)")
                }

                if !multiclassing.entries.isEmpty {
                    EntryView(multiclassing.entries)
                }

                if let proficiencies = multiclassing.proficienciesGained {
                    Text(
                        "When you gain a level in a class other than your first, you gain only some of that class’s starting proficiencies.",
                        bundle: .module,
                    )
                    .padding(.bottom, 8)

                    CharacterClassProficiencies(proficiencies, edition: edition)
                }
            }
        }
    }
}

#Preview("Modern") {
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
        VStack(alignment: .leading) {
            CharacterClassMulticlassing(characterClass, edition: .modern)
        }
        .tint(.statBlock)
        .padding()
    }
}

#Preview("Legacy") {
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
        VStack(alignment: .leading) {
            CharacterClassMulticlassing(characterClass, edition: .legacy)
        }
        .tint(.statBlock)
        .padding()
    }
}

#Preview("Other Prerequisites") {
    let characterClass = CharacterClass(
        name: "Lycanthrope",
        source: "HB",
        multiclassing: .init(
            requirements: .init(alternatives: [[.strength: 13, .dexterity: 13]]),
            otherRequirements: "Curse of Lycanthropy",
        ),
    )

    ScrollView {
        VStack(alignment: .leading) {
            CharacterClassMulticlassing(characterClass, edition: .legacy)
        }
        .tint(.statBlock)
        .padding()
    }
}
