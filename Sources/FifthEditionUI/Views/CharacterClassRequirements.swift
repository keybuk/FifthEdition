//
//  CharacterClassRequirements.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

/// View displaying the requirements of a class, in the stats of the class.
struct CharacterClassRequirements: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Requirements to display.
    private let requirements: CharacterClass.Requirements

    /// Creates a view displaying the requirements of a class.
    /// - Parameter requirements: Requirements to display.
    init(_ requirements: CharacterClass.Requirements) {
        self.requirements = requirements
    }

    var body: some View {
        if !requirements.abilities.isEmpty || !requirements.alternatives.isEmpty {
            Stat("Ability Score Minimum:", "\(requirements, style: markupStyle, locale: locale)")
        }

        if !requirements.entries.isEmpty {
            EntryView(requirements.entries)
        }
    }
}

#Preview {
    ScrollView {
        VStack(alignment: .leading) {
            CharacterClassRequirements(.init(
                alternatives: [[.strength: 13, .dexterity: 13]],
                entries: ["You must have made a pact with a patron."],
            ))
        }
        .tint(.statBlock)
        .padding()
    }
}
