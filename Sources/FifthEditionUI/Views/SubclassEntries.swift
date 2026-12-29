//
//  SubclassEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

/// View displaying a subclass.
///
/// A ``SubclassEntries`` view displays the name of the subclass, the text that introduces it, and then each of its
/// features in order.
///
/// ```swift
/// SubclassEntries(subclass: subclass, features: subclassFeatures)
///     .tint(.statBlock)
/// ```
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``. In the legacy edition, the formulas for save DCs
/// and attack modifiers are in the format of 2014 books.
public struct SubclassEntries: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Subclass to display.
    private let subclass: Subclass

    /// Features of the subclass.
    private let features: [SubclassFeature]

    /// Edition whose format to display the subclass in.
    private let edition: Edition

    /// Creates a view of a subclass.
    ///
    /// - Parameters:
    ///   - subclass: Subclass to display.
    ///   - features: Features of the subclass, which may be among those of others.
    ///   - edition: Edition whose format to display the subclass in, or `nil` for the edition inferred from the
    ///     subclass.
    public init(subclass: Subclass, features: [SubclassFeature], edition: Edition? = nil) {
        self.subclass = subclass
        self.features = features
        self.edition = edition ?? subclass.edition
    }

    public var body: some View {
        VStack(alignment: .leading) {
            Text("\(subclass.name)", bundle: .module)
                .contentHeading(edition: edition)

            EntryView(subclass.printedEntries(using: features, edition: edition, locale: locale))
                .entryDepth(.subtitle)
                .abilityFormulaStyle(edition: edition)
        }
        .idealHeight()
    }
}

#Preview("Inferred (Modern)") {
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
        SubclassEntries(subclass: subclass, features: subclassFeatures)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let subclass = Subclass(
        name: "Path of the Berserker",
        shortName: "Berserker",
        source: "PHB",
        hasReprint: true,
        characterClass: "Barbarian|PHB",
        features: [
            "Path of the Berserker|Barbarian|PHB|Berserker|PHB|3",
            "Mindless Rage|Barbarian|PHB|Berserker|PHB|6",
        ],
    )
    let subclassFeatures = [
        SubclassFeature(
            name: "Path of the Berserker",
            source: "PHB",
            subclass: "Berserker|Barbarian|PHB|PHB",
            level: 3,
            entries: [
                "{@i Channel Rage into Violent Fury}",
                .refSubclassFeature(.init("Frenzy|Barbarian|PHB|Berserker|PHB|3")),
            ],
        ),
        SubclassFeature(
            name: "Frenzy",
            source: "PHB",
            subclass: "Berserker|Barbarian|PHB|PHB",
            level: 3,
            entries: ["You deal extra damage to the first target you hit on your turn."],
        ),
        SubclassFeature(
            name: "Mindless Rage",
            source: "PHB",
            subclass: "Berserker|Barbarian|PHB|PHB",
            level: 6,
            entries: ["You have Immunity to the Charmed and Frightened conditions while your Rage is active."],
        ),
    ]

    ScrollView {
        SubclassEntries(subclass: subclass, features: subclassFeatures)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let subclass = Subclass(
        name: "Path of the Berserker",
        shortName: "Berserker",
        source: "PHB",
        hasReprint: true,
        characterClass: "Barbarian|PHB",
        features: [
            "Path of the Berserker|Barbarian|PHB|Berserker|PHB|3",
            "Mindless Rage|Barbarian|PHB|Berserker|PHB|6",
        ],
    )
    let subclassFeatures = [
        SubclassFeature(
            name: "Path of the Berserker",
            source: "PHB",
            subclass: "Berserker|Barbarian|PHB|PHB",
            level: 3,
            entries: [
                "{@i Channel Rage into Violent Fury}",
                .refSubclassFeature(.init("Frenzy|Barbarian|PHB|Berserker|PHB|3")),
            ],
        ),
        SubclassFeature(
            name: "Frenzy",
            source: "PHB",
            subclass: "Berserker|Barbarian|PHB|PHB",
            level: 3,
            entries: ["You deal extra damage to the first target you hit on your turn."],
        ),
        SubclassFeature(
            name: "Mindless Rage",
            source: "PHB",
            subclass: "Berserker|Barbarian|PHB|PHB",
            level: 6,
            entries: ["You have Immunity to the Charmed and Frightened conditions while your Rage is active."],
        ),
    ]

    ScrollView {
        SubclassEntries(subclass: subclass, features: subclassFeatures, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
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
        SubclassEntries(subclass: subclass, features: subclassFeatures, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}
