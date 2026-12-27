//
//  PsionicEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/26/26.
//

import FifthEdition
import SwiftUI

/// View displaying a psionic's description.
///
/// A ``PsionicEntries`` view displays the description of a psionic, followed by the benefit of focusing on it and each
/// of its modes when it is a discipline.
///
/// Together with ``PsionicStats`` it makes a complete psionic:
/// ```swift
/// VStack(alignment: .leading) {
///     PsionicStats(psionic: psionic)
///     PsionicEntries(psionic: psionic)
/// }
/// .tint(.statBlock)
/// ```
///
/// Both editions display a psionic's description in the same format, so the edition is accepted for consistency with
/// ``PsionicStats`` and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct PsionicEntries: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Psionic to display.
    private let psionic: Psionic

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a psionic's description.
    ///
    /// - Parameters:
    ///   - psionic: Psionic to display.
    ///   - edition: Edition whose format to display the psionic in, or `nil` for the edition inferred from the psionic;
    ///     ignored, since both editions use the same format.
    public init(psionic: Psionic, edition: Edition? = nil) {
        self.psionic = psionic
        self.edition = edition
    }

    public var body: some View {
        EntryView(psionic.printedEntries(locale: locale))
            .entryDepth(.inline)
            .padding(.top, 8)
    }
}

#Preview {
    let psionic = Psionic(
        name: "Adaptive Body",
        source: "UATheMysticClass",
        type: .discipline,
        order: .immortal,
        entries: ["You alter your body to suit the place that you are in, however unpleasant it is."],
        focus: "While focused on this discipline, you don't need to eat, breathe, or sleep.",
        modes: [
            .init(
                name: "Environmental Adaptation",
                cost: 2...2,
                entries: ["You or a creature you touch ignores extreme heat and cold for the next hour."],
            ),
            .init(
                name: "Energy Immunity",
                cost: 7...7,
                concentration: .init(1, .hour),
                entries: ["A creature you touch has immunity to fire damage until your {@status concentration} ends."],
            ),
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            PsionicStats(psionic: psionic)
            PsionicEntries(psionic: psionic)
        }
        .tint(.statBlock)
        .padding()
    }
}

#Preview("Submodes") {
    let psionic = Psionic(
        name: "Bestial Form",
        source: "UATheMysticClass",
        type: .discipline,
        order: .immortal,
        entries: ["You turn into something with more teeth."],
        modes: [
            .init(
                name: "Bestial Transformation",
                entries: ["Choose one or more of the following effects, and add their costs together."],
                submodes: [
                    .init(name: "Amphibious", cost: 2...2, entries: ["You gain gills."]),
                    .init(name: "Flight", cost: 5...5, entries: ["You gain a pair of wings, and a flying speed."]),
                ],
            ),
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            PsionicStats(psionic: psionic)
            PsionicEntries(psionic: psionic)
        }
        .tint(.statBlock)
        .padding()
    }
}

#Preview("Talent") {
    let psionic = Psionic(
        name: "Beacon",
        source: "UATheMysticClass",
        type: .talent,
        entries: ["You glow, in a color of your choice, for 1 hour."],
    )

    ScrollView {
        VStack(alignment: .leading) {
            PsionicStats(psionic: psionic)
            PsionicEntries(psionic: psionic)
        }
        .tint(.statBlock)
        .padding()
    }
}
