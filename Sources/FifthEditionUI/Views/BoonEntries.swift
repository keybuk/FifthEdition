//
//  BoonEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/26/26.
//

import FifthEdition
import SwiftUI

/// View displaying a boon's description.
///
/// A ``BoonEntries`` view displays the changes a boon makes to ability scores and the spells it gives, followed by its
/// description.
///
/// Together with ``BoonStats`` it makes a complete boon:
/// ```swift
/// VStack(alignment: .leading) {
///     BoonStats(boon: boon)
///     BoonEntries(boon: boon)
/// }
/// .tint(.statBlock)
/// ```
///
/// The books of both editions display a boon's description in the same format, so the edition is accepted for
/// consistency with ``BoonStats`` and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct BoonEntries: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Boon to display.
    private let boon: Boon

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a boon's description.
    ///
    /// - Parameters:
    ///   - boon: Boon to display.
    ///   - edition: Edition whose format to display the boon in, or `nil` for the edition inferred from the boon;
    ///     ignored, since both editions use the same format.
    public init(boon: Boon, edition: Edition? = nil) {
        self.boon = boon
        self.edition = edition
    }

    public var body: some View {
        EntryView(boon.printedEntries(locale: locale))
            .entryDepth(.inline)
            .padding(.top, 8)
    }
}

#Preview {
    let boon = Boon(
        name: "Demonic Boon of Orcus",
        source: "MTF",
        reprintedAs: ["Cult of Orcus|MPMM"],
        type: .demonic,
        abilityScoreAdjustment: "Up to a +4 bonus to Intelligence, Wisdom, or both",
        signatureSpells: "{@spell False life} (1st level), {@spell animate dead} (3rd level)",
        entries: [
            "Orcus rewards those who send him the dead.",
            .entries(.init(name: "Grave Company", entries: ["Undead ignore this creature unless it attacks them."])),
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            BoonStats(boon: boon)
            BoonEntries(boon: boon)
        }
        .tint(.statBlock)
        .padding()
    }
}

#Preview("Without Details") {
    let boon = Boon(
        name: "Demonic Boon of Balor",
        source: "MTF",
        type: .demonic,
        entries: ["The recipient explodes when it dies, which it will."],
    )

    ScrollView {
        VStack(alignment: .leading) {
            BoonStats(boon: boon)
            BoonEntries(boon: boon)
        }
        .tint(.statBlock)
        .padding()
    }
}
