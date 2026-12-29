//
//  CharacterClassProficiencies.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

/// View displaying the proficiencies that a class gives, in the stats of the class.
///
/// The books of each edition give the proficiencies in an order of their own. A kind of proficiency that the class
/// doesn't give is left out, except that the legacy edition says so for a new character.
struct CharacterClassProficiencies: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Proficiencies to display.
    private let proficiencies: CharacterClass.StartingProficiencies

    /// Saving throws that the class gives proficiency in, or `nil` when the character has the class in addition to
    /// another.
    private let savingThrows: Set<Ability>?

    /// Edition whose format to display the proficiencies in.
    private let edition: Edition

    /// Creates a view displaying proficiencies.
    /// - Parameters:
    ///   - proficiencies: Proficiencies to display.
    ///   - savingThrows: Saving throws that the class gives proficiency in, or `nil` when the character has the class
    ///     in addition to another.
    ///   - edition: Edition whose format to display the proficiencies in.
    init(
        _ proficiencies: CharacterClass.StartingProficiencies,
        savingThrows: Set<Ability>? = nil,
        edition: Edition,
    ) {
        self.proficiencies = proficiencies
        self.savingThrows = savingThrows
        self.edition = edition
    }

    var body: some View {
        switch edition {
        case .modern: modern
        case .legacy: legacy
        }
    }

    /// Proficiencies in the order of 2024 books.
    @ViewBuilder
    private var modern: some View {
        if let savingThrows, !savingThrows.isEmpty {
            Stat("Saving Throw Proficiencies:", "\(savingThrows, style: markupStyle, locale: locale)")
        }

        if !proficiencies.skills.isEmpty {
            Stat("Skill Proficiencies:", "\(proficiencies.skills, style: markupStyle, locale: locale)")
        }

        if !proficiencies.weapons.isEmpty {
            Stat("Weapon Proficiencies:", "\(proficiencies.weapons, style: markupStyle, locale: locale)")
        }

        if !proficiencies.tools.isEmpty {
            Stat(
                "Tool Proficiencies:",
                "\(proficiencies.tools, format: .toolProficiencies(), style: markupStyle, locale: locale)",
            )
        }

        if !proficiencies.armor.isEmpty {
            Stat("Armor Training:", "\(proficiencies.armor, style: markupStyle, locale: locale)")
        }
    }

    /// Proficiencies in the order of 2014 books.
    @ViewBuilder
    private var legacy: some View {
        if !proficiencies.armor.isEmpty {
            Stat(
                "Armor:",
                "\(proficiencies.armor, format: .armorTraining(case: .sentence, noun: .repeated), style: markupStyle, locale: locale)",
            )
        } else if savingThrows != nil {
            Stat("Armor:", "None")
        }

        if !proficiencies.weapons.isEmpty {
            Stat(
                "Weapons:",
                "\(proficiencies.weapons, format: .weaponTraining(case: .sentence, noun: .repeated), style: markupStyle, locale: locale)",
            )
        } else if savingThrows != nil {
            Stat("Weapons:", "None")
        }

        if !proficiencies.tools.isEmpty {
            Stat(
                "Tools:",
                "\(proficiencies.tools, format: .toolProficiencies(list: .sentence), style: markupStyle, locale: locale)",
            )
        } else if savingThrows != nil {
            Stat("Tools:", "None")
        }

        if let savingThrows, !savingThrows.isEmpty {
            Stat(
                "Saving Throws:",
                "\(savingThrows, format: .abilities(width: .narrow), style: markupStyle, locale: locale)",
            )
        } else if savingThrows != nil {
            Stat("Saving Throws:", "None")
        }

        if !proficiencies.skills.isEmpty {
            Stat(
                "Skills:",
                "\(proficiencies.skills, format: .skillProficiencies(choice: .sentence), style: markupStyle, locale: locale)",
            )
        } else if savingThrows != nil {
            Stat("Skills:", "None")
        }
    }
}

#Preview {
    let proficiencies = CharacterClass.StartingProficiencies(
        armor: [.category(.light), .category(.medium), .category(.shield)],
        weapons: [.category(.simple), .described("{@item longsword|phb|longswords}")],
        tools: ["three musical instruments of your choice"],
        skills: [.init(choices: [.init(from: [.group(.any)], count: 3)])],
    )

    ScrollView {
        VStack(alignment: .leading) {
            CharacterClassProficiencies(proficiencies, savingThrows: [.dexterity, .charisma], edition: .modern)

            Divider()

            CharacterClassProficiencies(proficiencies, savingThrows: [.dexterity, .charisma], edition: .legacy)

            Divider()

            CharacterClassProficiencies(proficiencies, edition: .legacy)
        }
        .tint(.statBlock)
        .padding()
    }
}
