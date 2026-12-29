//
//  CharacterClassEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

/// View displaying the features of a class.
///
/// A ``CharacterClassEntries`` view displays the text of each feature that the class gives, in order, with those of a
/// subclass where the class gives them.
///
/// Together with ``CharacterClassStats`` and ``CharacterClassTable`` it makes a complete class:
/// ```swift
/// VStack(alignment: .leading) {
///     CharacterClassStats(characterClass: characterClass)
///     CharacterClassTable(characterClass: characterClass, features: features)
///     CharacterClassEntries(characterClass: characterClass, features: features)
/// }
/// .tint(.statBlock)
/// ```
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``. In the legacy edition, the formulas for save DCs
/// and attack modifiers are in the format of 2014 books.
///
/// The options that a feature refers to are displayed by the views set by
/// ``SwiftUICore/View/entryClassFeature(content:)``, ``SwiftUICore/View/entryFeat(content:)``,
/// ``SwiftUICore/View/entryOptionalFeature(content:)``, and ``SwiftUICore/View/entrySubclassFeature(content:)``.
public struct CharacterClassEntries: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Class to display.
    private let characterClass: CharacterClass

    /// Features of the class.
    private let features: [ClassFeature]

    /// Subclass whose features to display.
    private let subclass: Subclass?

    /// Features of the subclass.
    private let subclassFeatures: [SubclassFeature]

    /// Edition whose format to display the class in.
    private let edition: Edition

    /// Creates a view of a class's features.
    ///
    /// - Parameters:
    ///   - characterClass: Class to display.
    ///   - features: Features of the class, which may be among those of others.
    ///   - subclass: Subclass whose features to display with those of the class, or `nil` for the class alone.
    ///   - subclassFeatures: Features of the subclass, which may be among those of others.
    ///   - edition: Edition whose format to display the class in, or `nil` for the edition inferred from the class.
    public init(
        characterClass: CharacterClass,
        features: [ClassFeature],
        subclass: Subclass? = nil,
        subclassFeatures: [SubclassFeature] = [],
        edition: Edition? = nil,
    ) {
        self.characterClass = characterClass
        self.features = features
        self.subclass = subclass
        self.subclassFeatures = subclassFeatures
        self.edition = edition ?? characterClass.edition
    }

    public var body: some View {
        EntryView(characterClass.printedEntries(
            using: features,
            subclass: subclass,
            subclassFeatures: subclassFeatures,
            edition: edition,
            locale: locale,
        ))
        .abilityFormulaStyle(edition: edition)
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
    )
    let features = [
        ClassFeature(
            name: "Rage",
            source: "XPHB",
            characterClass: "Barbarian|XPHB",
            level: 1,
            entries: [
                "You can imbue yourself with a primal power called Rage.",
                .entries(.init(name: "Damage Resistance", entries: ["You have Resistance to physical damage."])),
            ],
        ),
        ClassFeature(
            name: "Barbarian Subclass",
            source: "XPHB",
            characterClass: "Barbarian|XPHB",
            level: 3,
            entries: ["You choose a path that shapes the nature of your rage."],
        ),
    ]

    ScrollView {
        CharacterClassEntries(characterClass: characterClass, features: features)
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
    )
    let features = [
        ClassFeature(
            name: "Rage",
            source: "PHB",
            characterClass: "Barbarian|PHB",
            level: 1,
            entries: [
                "You can imbue yourself with a primal power called Rage.",
                .entries(.init(name: "Damage Resistance", entries: ["You have Resistance to physical damage."])),
            ],
        ),
        ClassFeature(
            name: "Primal Path",
            source: "PHB",
            characterClass: "Barbarian|PHB",
            level: 3,
            entries: ["You choose a path that shapes the nature of your rage."],
        ),
    ]

    ScrollView {
        CharacterClassEntries(characterClass: characterClass, features: features)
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
    )
    let features = [
        ClassFeature(
            name: "Rage",
            source: "PHB",
            characterClass: "Barbarian|PHB",
            level: 1,
            entries: [
                "You can imbue yourself with a primal power called Rage.",
                .entries(.init(name: "Damage Resistance", entries: ["You have Resistance to physical damage."])),
            ],
        ),
        ClassFeature(
            name: "Primal Path",
            source: "PHB",
            characterClass: "Barbarian|PHB",
            level: 3,
            entries: ["You choose a path that shapes the nature of your rage."],
        ),
    ]

    ScrollView {
        CharacterClassEntries(characterClass: characterClass, features: features, edition: .modern)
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
    )
    let features = [
        ClassFeature(
            name: "Rage",
            source: "XPHB",
            characterClass: "Barbarian|XPHB",
            level: 1,
            entries: [
                "You can imbue yourself with a primal power called Rage.",
                .entries(.init(name: "Damage Resistance", entries: ["You have Resistance to physical damage."])),
            ],
        ),
        ClassFeature(
            name: "Barbarian Subclass",
            source: "XPHB",
            characterClass: "Barbarian|XPHB",
            level: 3,
            entries: ["You choose a path that shapes the nature of your rage."],
        ),
    ]

    ScrollView {
        CharacterClassEntries(characterClass: characterClass, features: features, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("With Subclass") {
    let characterClass = CharacterClass(
        name: "Barbarian",
        source: "XPHB",
        features: [
            "Rage|Barbarian|XPHB|1",
            .init("Barbarian Subclass|Barbarian|XPHB|3", subclassGain: .additional),
        ],
    )
    let features = [
        ClassFeature(
            name: "Rage",
            source: "XPHB",
            characterClass: "Barbarian|XPHB",
            level: 1,
            entries: [
                "You can imbue yourself with a primal power called Rage.",
                .entries(.init(name: "Damage Resistance", entries: ["You have Resistance to physical damage."])),
            ],
        ),
        ClassFeature(
            name: "Barbarian Subclass",
            source: "XPHB",
            characterClass: "Barbarian|XPHB",
            level: 3,
            entries: ["You choose a path that shapes the nature of your rage."],
        ),
    ]
    let subclass = Subclass(
        name: "Path of the Berserker",
        shortName: "Berserker",
        source: "XPHB",
        characterClass: "Barbarian|XPHB",
        features: [
            "Path of the Berserker|Barbarian|XPHB|Berserker|XPHB|3",
            "Mindless Rage|Barbarian|XPHB|Berserker|XPHB|6",
        ],
    )
    let subclassFeatures = [
        SubclassFeature(
            name: "Path of the Berserker",
            source: "XPHB",
            subclass: "Berserker|Barbarian|XPHB|XPHB",
            level: 3,
            entries: [
                "{@i Channel Rage into Violent Fury}",
                .refSubclassFeature(.init("Frenzy|Barbarian|XPHB|Berserker|XPHB|3")),
            ],
        ),
        SubclassFeature(
            name: "Frenzy",
            source: "XPHB",
            subclass: "Berserker|Barbarian|XPHB|XPHB",
            level: 3,
            entries: ["You deal extra damage to the first target you hit on your turn."],
        ),
        SubclassFeature(
            name: "Mindless Rage",
            source: "XPHB",
            subclass: "Berserker|Barbarian|XPHB|XPHB",
            level: 6,
            entries: ["You have Immunity to the Charmed and Frightened conditions while your Rage is active."],
        ),
    ]

    ScrollView {
        CharacterClassEntries(
            characterClass: characterClass,
            features: features,
            subclass: subclass,
            subclassFeatures: subclassFeatures,
        )
        .tint(.statBlock)
        .padding()
    }
}
