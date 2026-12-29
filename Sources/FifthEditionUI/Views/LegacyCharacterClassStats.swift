//
//  LegacyCharacterClassStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

/// View displaying a class's stats in the format of 2014 books.
///
/// A ``LegacyCharacterClassStats`` view displays the part of a class before its features: the abilities that matter to
/// it, its hit points and proficiencies, the equipment it starts with, and the rules for gaining it in addition to
/// another.
///
/// ## Styling
/// Headings use the active ``tint(_:)`` color, which is usually the red of the books:
/// ```swift
/// LegacyCharacterClassStats(characterClass: characterClass)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct LegacyCharacterClassStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Class to display.
    private let characterClass: CharacterClass

    /// Creates a view of a class's stats.
    ///
    /// - Parameter characterClass: Class to display.
    public init(characterClass: CharacterClass) {
        self.characterClass = characterClass
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("\(characterClass.name)", bundle: .module)
                .contentHeading(edition: .legacy)

            CharacterClassSubheading(characterClass)
                .foregroundStyle(Color.primary)

            if let requirements = characterClass.requirements {
                StatSection("Prerequisites") {
                    CharacterClassRequirements(requirements)
                }
            }

            if let hitDie = characterClass.hitDie {
                StatSection("Hit Points") {
                    hitPoints(hitDie)
                }
            }

            if characterClass.startingProficiencies != nil || !characterClass.savingThrows.isEmpty {
                StatSection("Proficiencies") {
                    CharacterClassProficiencies(
                        characterClass.startingProficiencies ?? .init(),
                        savingThrows: characterClass.savingThrows,
                        edition: .legacy,
                    )
                }
            }

            if let equipment = characterClass.startingEquipment {
                StatSection("Equipment") {
                    EntryView(equipment.printedEntries(locale: locale))
                }
            }

            CharacterClassMulticlassing(characterClass, edition: .legacy)
        }
        .idealHeight()
    }

    /// Returns the view of the hit points that the class gives.
    /// - Parameter hitDie: Die rolled for hit points.
    @ViewBuilder
    private func hitPoints(_ hitDie: Die) -> some View {
        // Capitalization of English game term not localized.
        let name = characterClass.name.lowercased()
        let hitDice = Dice.dice(hitDie)
        let format: Dice.FormatStyle = .dice(roll: .dice(.dice(hitDice), name: nil))

        Stat("Hit Dice:", "\(hitDice, format: format, style: markupStyle, locale: locale) per \(name) level")

        Stat("Hit Points at 1st Level:", "\(hitDie.sides) + your Constitution modifier")

        // The fixed number is the average of the die, rounded up.
        Stat(
            "Hit Points at Higher Levels:",
            "\(hitDice, format: format, style: markupStyle, locale: locale) (or \(hitDie.sides / 2 + 1)) + your Constitution modifier per \(name) level after 1st",
        )
    }
}

#Preview {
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
        LegacyCharacterClassStats(characterClass: characterClass)
            .tint(.statBlock)
            .padding()
    }
}
