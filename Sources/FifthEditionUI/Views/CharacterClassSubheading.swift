//
//  CharacterClassSubheading.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

/// View displaying the line beneath the name of a class, which says what kind of class it is.
///
/// Only a few classes have one: those for heroes, and those that present another under a new name.
struct CharacterClassSubheading: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Class to display the kind of.
    private let characterClass: CharacterClass

    /// Creates a view displaying what kind of class a class is.
    /// - Parameter characterClass: Class to display the kind of.
    init(_ characterClass: CharacterClass) {
        self.characterClass = characterClass
    }

    var body: some View {
        if characterClass.isHero {
            Text("Hero Class", bundle: .module)
                .italic()
        }

        if !characterClass.reskinOf.isEmpty {
            Text(
                "Reskin of \(characterClass.reskinOf, format: .uids(.class), style: markupStyle, locale: locale)",
                bundle: .module,
            )
            .italic()
        }
    }
}

#Preview {
    let characterClass = CharacterClass(
        name: "Death Knight",
        source: "WoW",
        isHero: true,
        reskinOf: ["Fighter|XPHB"],
    )

    VStack(alignment: .leading) {
        CharacterClassSubheading(characterClass)
    }
    .tint(.statBlock)
    .padding()
}
