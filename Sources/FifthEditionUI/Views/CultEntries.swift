//
//  CultEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/26/26.
//

import FifthEdition
import SwiftUI

/// View displaying a cult's description.
///
/// A ``CultEntries`` view displays the goals of a cult, its typical members and their spells, followed by its
/// description.
///
/// Together with ``CultStats`` it makes a complete cult:
/// ```swift
/// VStack(alignment: .leading) {
///     CultStats(cult: cult)
///     CultEntries(cult: cult)
/// }
/// .tint(.statBlock)
/// ```
///
/// The books of both editions display a cult's description in the same format, so the edition is accepted for
/// consistency with ``CultStats`` and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct CultEntries: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Cult to display.
    private let cult: Cult

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a cult's description.
    ///
    /// - Parameters:
    ///   - cult: Cult to display.
    ///   - edition: Edition whose format to display the cult in, or `nil` for the edition inferred from the cult;
    ///     ignored, since both editions use the same format.
    public init(cult: Cult, edition: Edition? = nil) {
        self.cult = cult
        self.edition = edition
    }

    public var body: some View {
        EntryView(cult.printedEntries(locale: locale))
            .entryDepth(.inline)
            .padding(.top, 8)
    }
}

#Preview {
    let cult = Cult(
        name: "Cult of Levistus",
        source: "MTF",
        type: .diabolical,
        goal: "Survival, and revenge on those who wronged them",
        cultists: "{@creature Assassin}, {@creature bandit captain}, {@creature cult fanatic}, {@creature spy}",
        signatureSpells: "{@spell Blade ward} (cantrip), {@spell expeditious retreat} (1st level)",
        entries: [
            "Levistus is trapped in ice, and helps those who feel trapped too.",
            .entries(.init(name: "Cold Comfort", entries: ["The leader of the cult has resistance to cold damage."])),
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            CultStats(cult: cult)
            CultEntries(cult: cult)
        }
        .tint(.statBlock)
        .padding()
    }
}

#Preview("Without Details") {
    let cult = Cult(
        name: "Cult of the Eternal Flame",
        source: "PotA",
        type: .elemental,
        entries: ["The cult believes that everything is better on fire."],
    )

    ScrollView {
        VStack(alignment: .leading) {
            CultStats(cult: cult)
            CultEntries(cult: cult)
        }
        .tint(.statBlock)
        .padding()
    }
}
