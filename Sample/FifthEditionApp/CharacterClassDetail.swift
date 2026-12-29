//
//  CharacterClassDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying a class, with the features of a subclass that can be chosen, and rolls that can be made.
struct CharacterClassDetail: View {
    /// Content that the features and subclasses are looked up in.
    @Environment(Library.self) private var library

    /// Identifier of the subclass to display the features of, or `nil` for the class alone.
    @State private var selection: Subclass.Identifier?

    /// Class to display.
    private let characterClass: CharacterClass

    /// Creates a view of a class.
    /// - Parameter characterClass: Class to display.
    init(characterClass: CharacterClass) {
        self.characterClass = characterClass
    }

    var body: some View {
        let subclasses = library.subclasses(of: characterClass)
        let subclass = subclasses.first { $0.identifier == selection }
        let features = characterClass.features.compactMap { library.classFeatures[$0.identifier] }

        VStack(alignment: .leading) {
            CharacterClassStats(characterClass: characterClass)

            if !subclasses.isEmpty {
                picker(of: subclasses)
            }

            CharacterClassTable(characterClass: characterClass, features: features, subclass: subclass)
            CharacterClassEntries(
                characterClass: characterClass,
                features: features,
                subclass: subclass,
                subclassFeatures: library.features(of: subclass),
            )
        }
        .statBlockStyle(edition: characterClass.edition)
    }

    /// Returns the control that chooses a subclass.
    /// - Parameter subclasses: Subclasses to choose from.
    private func picker(of subclasses: [Subclass]) -> some View {
        Picker("Subclass", selection: $selection) {
            Text("None")
                .tag(Subclass.Identifier?.none)

            ForEach(subclasses, id: \.identifier) { subclass in
                Text("\(subclass.name) (\(subclass.source))")
                    .tag(Optional(subclass.identifier))
            }
        }
        .fixedSize()
        .padding(.vertical, 8)
    }
}

#Preview {
    ScrollView {
        CharacterClassDetail(characterClass: CharacterClass(
            name: "Barbarian",
            source: "XPHB",
            primaryAbility: [[.strength]],
            hitDie: .d12,
            savingThrows: [.strength, .constitution],
            features: ["Rage|Barbarian|XPHB|1"],
        ))
        .padding()
    }
    .environment(Library())
    .environment(PopoverQueue())
}
