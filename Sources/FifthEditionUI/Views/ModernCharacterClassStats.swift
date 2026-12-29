//
//  ModernCharacterClassStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

/// View displaying a class's stats in the format of 2024 books.
///
/// A ``ModernCharacterClassStats`` view displays the part of a class before its features: the abilities that matter to
/// it, its hit points and proficiencies, the equipment it starts with, and the rules for gaining it in addition to
/// another.
///
/// ## Styling
/// Headings use the active ``tint(_:)`` color, which is usually the red of the books:
/// ```swift
/// ModernCharacterClassStats(characterClass: characterClass)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct ModernCharacterClassStats: View {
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
        VStack(alignment: .leading) {
            Text("\(characterClass.name)", bundle: .module)
                .contentHeading(edition: .modern)

            CharacterClassSubheading(characterClass)
                .foregroundStyle(Color.secondary)

            if let requirements = characterClass.requirements {
                StatSection("Prerequisites") {
                    CharacterClassRequirements(requirements)
                }
            }

            if hasTraits {
                StatSection("Core \(characterClass.name) Traits") {
                    traits
                }
            }

            CharacterClassMulticlassing(characterClass, edition: .modern)
        }
        .idealHeight()
    }

    /// Whether the class has any of the traits that the section displays.
    private var hasTraits: Bool {
        !characterClass.primaryAbility.isEmpty
            || characterClass.hitDie != nil
            || !characterClass.savingThrows.isEmpty
            || characterClass.startingProficiencies != nil
            || characterClass.startingEquipment != nil
    }

    /// Traits of the class.
    @ViewBuilder
    private var traits: some View {
        if !characterClass.primaryAbility.isEmpty {
            Stat("Primary Ability:", "\(characterClass.primaryAbility, style: markupStyle, locale: locale)")
        }

        if let hitDie = characterClass.hitDie {
            let format: Die.FormatStyle = .die(case: .uppercased, roll: .dice(.dice(.dice(hitDie)), name: nil))

            Stat(
                "Hit Point Die:",
                "\(hitDie, format: format, style: markupStyle, locale: locale) per \(characterClass.name) level",
            )
        }

        CharacterClassProficiencies(
            characterClass.startingProficiencies ?? .init(),
            savingThrows: characterClass.savingThrows,
            edition: .modern,
        )

        if let equipment = characterClass.startingEquipment {
            // The first paragraph follows the title when it is text.
            let entries = equipment.printedEntries(locale: locale)
            if let first = entries.first, first.isText {
                Stat("Starting Equipment:", "\(entry: first, style: markupStyle, locale: locale)")

                if entries.count > 1 {
                    EntryView(Array(entries.dropFirst()))
                }
            } else {
                EntryView(entries)
            }
        }
    }
}

#Preview {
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
        ModernCharacterClassStats(characterClass: characterClass)
            .tint(.statBlock)
            .padding()
    }
}
