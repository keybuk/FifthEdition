//
//  SpecialAbilityScores.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying the ability scores that are special rules, rather than numbers.
///
/// Abilities that have the same rules share a line, with their names in bold and the active ``tint(_:)`` color.
struct SpecialAbilityScores: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Ability scores to display.
    private let abilities: [Ability: AbilityScore]

    /// Format style for the names of the abilities.
    private let abilityStyle: Ability.FormatStyle

    /// Creates a view of the ability scores that are special rules.
    ///
    /// - Parameters:
    ///   - abilities: Ability scores to display, those that are numbers are ignored.
    ///   - abilityStyle: Format style for the names of the abilities.
    init(abilities: [Ability: AbilityScore], abilityStyle: Ability.FormatStyle) {
        self.abilities = abilities.filter(\.value.isSpecial)
        self.abilityStyle = abilityStyle
    }

    var body: some View {
        ForEach(Ability.allCases, id: \.self) { ability in
            // The line is displayed in place of the first of the abilities that share it.
            let sharing = Ability.allCases.filter { abilities[$0] == abilities[ability] }
            if let abilityScore = abilities[ability], sharing.first == ability {
                let names = sharing.map { $0.formatted(abilityStyle.locale(locale)) }
                    .formatted(.list(type: .and, width: .narrow).locale(locale))
                Stat("\(names)", "\(abilityScore, style: markupStyle, locale: locale)")
            }
        }
    }
}

#Preview {
    let abilities: [Ability: AbilityScore] = [
        .strength: "Your Strength and Dexterity scores are equal to your Wisdom score.",
        .dexterity: "Your Strength and Dexterity scores are equal to your Wisdom score.",
        .constitution: 14,
    ]

    ScrollView {
        VStack(alignment: .leading) {
            SpecialAbilityScores(abilities: abilities, abilityStyle: .ability(width: .short))
        }
        .tint(.statBlock)
        .padding()
    }
}
