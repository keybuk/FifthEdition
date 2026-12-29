//
//  CharacterClassTable.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

/// View displaying the table of a class.
///
/// A ``CharacterClassTable`` view displays what a character of the class has at each level: the proficiency bonus, the
/// names of the features gained, and the columns of the class and its subclass. The names are links, which perform the
/// action set by ``SwiftUICore/View/onOpenReference(perform:)-(_)->_``.
///
/// The table scrolls sideways when it doesn't fit.
///
/// ## Styling
/// The rows are striped with the active ``tint(_:)`` color, and inline markup is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``.
public struct CharacterClassTable: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Class to display.
    private let characterClass: CharacterClass

    /// Features of the class.
    private let features: [ClassFeature]

    /// Subclass whose columns to display.
    private let subclass: Subclass?

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a class's table.
    ///
    /// - Parameters:
    ///   - characterClass: Class to display.
    ///   - features: Features of the class, which are only used to leave out of the table those that are printed in a
    ///     box of their own.
    ///   - subclass: Subclass whose columns to add, or `nil` for those of the class alone.
    ///   - edition: Edition whose format to display the class in, or `nil` for the edition inferred from the class.
    public init(
        characterClass: CharacterClass,
        features: [ClassFeature] = [],
        subclass: Subclass? = nil,
        edition: Edition? = nil,
    ) {
        self.characterClass = characterClass
        self.features = features
        self.subclass = subclass
        self.edition = edition
    }

    public var body: some View {
        EntryTable(
            characterClass.printedTable(using: features, subclass: subclass, edition: edition, locale: locale),
        )
        .padding(.top, 8)
    }
}

#Preview("Inferred (Modern)") {
    let characterClass = CharacterClass(
        name: "Barbarian",
        source: "XPHB",
        features: [
            "Rage|Barbarian|XPHB|1",
            .init("Barbarian Subclass|Barbarian|XPHB|3", subclassGain: .additional),
        ],
        tableGroups: [
            .init(columns: ["Rages", "Rage Damage"], rows: .entries([[2, "+2"], [2, "+2"], [3, "+2"]])),
        ],
    )

    ScrollView {
        CharacterClassTable(characterClass: characterClass)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let characterClass = CharacterClass(
        name: "Barbarian",
        source: "PHB",
        hasReprint: true,
        features: [
            "Rage|Barbarian|PHB|1",
            .init("Primal Path|Barbarian|PHB|3", subclassGain: .additional),
        ],
        tableGroups: [
            .init(columns: ["Rages", "Rage Damage"], rows: .entries([[2, "+2"], [2, "+2"], [3, "+2"]])),
        ],
    )

    ScrollView {
        CharacterClassTable(characterClass: characterClass)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let characterClass = CharacterClass(
        name: "Barbarian",
        source: "PHB",
        hasReprint: true,
        features: [
            "Rage|Barbarian|PHB|1",
            .init("Primal Path|Barbarian|PHB|3", subclassGain: .additional),
        ],
        tableGroups: [
            .init(columns: ["Rages", "Rage Damage"], rows: .entries([[2, "+2"], [2, "+2"], [3, "+2"]])),
        ],
    )

    ScrollView {
        CharacterClassTable(characterClass: characterClass, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let characterClass = CharacterClass(
        name: "Barbarian",
        source: "XPHB",
        features: [
            "Rage|Barbarian|XPHB|1",
            .init("Barbarian Subclass|Barbarian|XPHB|3", subclassGain: .additional),
        ],
        tableGroups: [
            .init(columns: ["Rages", "Rage Damage"], rows: .entries([[2, "+2"], [2, "+2"], [3, "+2"]])),
        ],
    )

    ScrollView {
        CharacterClassTable(characterClass: characterClass, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("With Subclass") {
    let characterClass = CharacterClass(
        name: "Fighter",
        source: "XPHB",
        features: [
            "Fighting Style|Fighter|XPHB|1",
            "Second Wind|Fighter|XPHB|1",
            .init("Fighter Subclass|Fighter|XPHB|3", subclassGain: .additional),
        ],
        tableGroups: [.init(columns: ["Second Wind"], rows: .entries([[2], [2], [2], [3]]))],
    )
    let subclass = Subclass(
        name: "Eldritch Knight",
        shortName: "Eldritch Knight",
        source: "XPHB",
        characterClass: "Fighter|XPHB",
        tableGroups: [
            .init(columns: ["Cantrips", "Prepared Spells"], rows: .entries([[0, 0], [0, 0], [2, 3], [2, 4]])),
            .init(
                title: "Spell Slots per Spell Level",
                columns: ["1st", "2nd", "3rd", "4th"],
                rows: .spellSlots([[0, 0, 0, 0], [0, 0, 0, 0], [2, 0, 0, 0], [3, 0, 0, 0]]),
            ),
        ],
    )

    ScrollView {
        CharacterClassTable(characterClass: characterClass, subclass: subclass)
            .tint(.statBlock)
            .padding()
    }
}
