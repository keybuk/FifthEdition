//
//  SpeciesStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a species' stats in the format of its edition.
///
/// A ``SpeciesStats`` view displays a species' stats with ``ModernSpeciesStats`` for the modern 5.5e (2024)
/// edition, or with ``LegacySpeciesStats`` for the legacy 5e (2014) edition.
///
/// The edition is the one inferred from the species unless another is given, so an app can present every species in
/// the format of one edition:
/// ```swift
/// SpeciesStats(species: species, edition: .modern)
/// ```
///
/// ## Styling
/// The species' name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be
/// used to apply the standard coloring to these elements while still using the primary UI color for the values for
/// higher contrast on a display:
/// ```swift
/// SpeciesStats(species: species)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct SpeciesStats: View {
    /// Species to display.
    private let species: Species

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a species' stats.
    ///
    /// - Parameters:
    ///   - species: Species to display.
    ///   - edition: Edition whose format to display the species in, or `nil` for the edition inferred from the species.
    public init(species: Species, edition: Edition? = nil) {
        self.species = species
        self.edition = edition
    }

    public var body: some View {
        switch edition ?? species.inferredEdition {
        case .legacy: LegacySpeciesStats(species: species)
        case .modern: ModernSpeciesStats(species: species)
        }
    }
}

#Preview("Inferred (Modern)") {
    let species = Species(
        name: "Goliath",
        source: "XPHB",
        edition: .modern,
        sizes: [.medium],
        sizeEntry: "Medium (about 7–8 feet tall)",
        speeds: 35,
        entries: [],
    )

    ScrollView {
        SpeciesStats(species: species)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let species = Species(
        name: "Fairy",
        source: "WBtW",
        types: [.fey],
        sizes: [.small],
        speeds: [.walk: [30], .fly: [.walkingSpeed]],
        lineage: .ravenloft,
        entries: [],
    )

    ScrollView {
        SpeciesStats(species: species)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let species = Species(
        name: "Fairy",
        source: "WBtW",
        types: [.fey],
        sizes: [.small],
        speeds: [.walk: [30], .fly: [.walkingSpeed]],
        lineage: .ravenloft,
        entries: [],
    )

    ScrollView {
        SpeciesStats(species: species, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let species = Species(
        name: "Goliath",
        source: "XPHB",
        edition: .modern,
        sizes: [.medium],
        sizeEntry: "Medium (about 7–8 feet tall)",
        speeds: 35,
        entries: [],
    )

    ScrollView {
        SpeciesStats(species: species, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}
