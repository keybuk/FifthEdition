//
//  ClassFeatureView.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

/// View displaying a class feature.
///
/// A ``ClassFeatureView`` displays the name of the feature, with its level in the format of 2024 books, and then its
/// text.
///
/// ```swift
/// ClassFeatureView(feature: feature, edition: characterClass.edition)
///     .tint(.statBlock)
/// ```
///
/// ## Styling
/// Headings use the active ``tint(_:)`` color, and inline markup is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``. In the legacy edition, the formulas for save DCs and attack modifiers are in
/// the format of 2014 books.
public struct ClassFeatureView: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Feature to display.
    private let feature: ClassFeature

    /// Edition whose format to display the feature in.
    private let edition: Edition

    /// Creates a view of a class feature.
    ///
    /// - Parameters:
    ///   - feature: Feature to display.
    ///   - edition: Edition whose format to display the feature in. A feature doesn't have an edition of its own, so
    ///     this is usually that of its class.
    public init(feature: ClassFeature, edition: Edition) {
        self.feature = feature
        self.edition = edition
    }

    public var body: some View {
        VStack(alignment: .leading) {
            Text("\(feature.printedName(edition: edition, locale: locale))", bundle: .module)
                .contentHeading(edition: edition)

            EntryView(feature.entries)
                .entryDepth(.subtitle)
                .abilityFormulaStyle(edition: edition)
        }
        .idealHeight()
    }
}

#Preview("Modern") {
    let feature = ClassFeature(
        name: "Spellcasting",
        source: "XPHB",
        characterClass: "Sorcerer|XPHB",
        level: 1,
        entries: [
            "Charisma is your spellcasting ability for your sorcerer spells.",
            .abilityDc(.init(name: "Spell", attributes: [.charisma])),
        ],
    )

    ScrollView {
        ClassFeatureView(feature: feature, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy") {
    let feature = ClassFeature(
        name: "Spellcasting",
        source: "PHB",
        characterClass: "Sorcerer|PHB",
        level: 1,
        entries: [
            "Charisma is your spellcasting ability for your sorcerer spells.",
            .abilityDc(.init(name: "Spell", attributes: [.charisma])),
        ],
    )

    ScrollView {
        ClassFeatureView(feature: feature, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}
