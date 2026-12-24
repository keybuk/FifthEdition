//
//  FeatEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a feat's description.
///
/// A ``FeatEntries`` view displays the part of a feat beneath its category and prerequisites: its benefits, with the
/// ability scores that it increases as the first of them.
///
/// Together with ``FeatStats`` it makes a complete feat:
/// ```swift
/// VStack(alignment: .leading) {
///     FeatStats(feat: feat)
///     FeatEntries(feat: feat)
/// }
/// .tint(.statBlock)
/// ```
///
/// The books of both editions display a feat's description in the same format, so the edition is accepted for
/// consistency with ``FeatStats`` and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct FeatEntries: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Feat to display.
    private let feat: Feat

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a feat's description.
    ///
    /// - Parameters:
    ///   - feat: Feat to display.
    ///   - edition: Edition whose format to display the feat in, or `nil` for the edition inferred from the feat;
    ///     ignored, since both editions use the same format.
    public init(feat: Feat, edition: Edition? = nil) {
        self.feat = feat
        self.edition = edition
    }

    public var body: some View {
        EntryView(feat.printedEntries(locale: locale))
            .entryDepth(.inline)
            .padding(.top, 8)
    }
}

#Preview {
    let feat = Feat(
        name: "Great Weapon Master",
        source: "XPHB",
        category: .general,
        prerequisites: [Prerequisite(level: 4, abilities: [[.strength: 13]])],
        abilityScoreIncreases: [AbilityScoreIncrease([.strength: 1])],
        entries: [
            "You gain the following benefits.",
            .entries(.init(name: "Hew", entries: [
                "Immediately after you score a Critical Hit, you can make one attack as a Bonus Action.",
            ])),
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            FeatStats(feat: feat)
            FeatEntries(feat: feat)
        }
        .tint(.statBlock)
        .padding()
    }
}
