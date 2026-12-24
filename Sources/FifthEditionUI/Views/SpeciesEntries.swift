//
//  SpeciesEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a species' description.
///
/// A ``SpeciesEntries`` view displays the part of a species beneath its stats, which describes its traits.
///
/// Together with ``SpeciesStats`` it makes a complete species:
/// ```swift
/// VStack(alignment: .leading) {
///     SpeciesStats(species: species)
///     SpeciesEntries(species: species)
/// }
/// .tint(.statBlock)
/// ```
///
/// The books of both editions display a species' description in the same format, so the edition is accepted for
/// consistency with ``SpeciesStats`` and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct SpeciesEntries: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Species to display.
    private let species: Species

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a species' description.
    ///
    /// - Parameters:
    ///   - species: Species to display.
    ///   - edition: Edition whose format to display the species in, or `nil` for the edition
    ///     inferred from the species; ignored, since both editions use the same format.
    public init(species: Species, edition: Edition? = nil) {
        self.species = species
        self.edition = edition
    }

    public var body: some View {
        EntryView(species.printedEntries(locale: locale))
            .entryDepth(.inline)
            .padding(.top, 8)
    }
}

#Preview {
    let species = Species(
        name: "Goliath",
        source: "XPHB",
        edition: .modern,
        sizes: [.medium],
        sizeEntry: "Medium (about 7–8 feet tall)",
        speeds: 35,
        entries: [
            "As a Goliath, you have these special traits.",
            .entries(.init(name: "Powerful Build", entries: [
                "You have {@variantrule Advantage|XPHB} on any ability check you make to end the Grappled condition.",
            ])),
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            SpeciesStats(species: species)
            SpeciesEntries(species: species)
        }
        .tint(.statBlock)
        .padding()
    }
}
