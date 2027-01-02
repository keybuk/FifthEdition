//
//  LegacySpeciesStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a legacy species' stats.
///
/// A ``LegacySpeciesStats`` view displays the ability scores, creature type, size, and speed of a legacy species, in
/// the format used in the 2014 5e edition books.
///
/// ## Styling
/// The species' name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be
/// used to apply the standard coloring to these elements while still using the primary UI color for the values for
/// higher contrast on a display:
/// ```swift
/// LegacySpeciesStats(species: species)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct LegacySpeciesStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Species to display.
    private let species: Species

    /// Creates a view of a species' stats.
    ///
    /// - Parameter species: Species to display.
    public init(species: Species) {
        self.species = species
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("\(species.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontDesign(.serif)
                .fontWeight(.semibold)
                .foregroundStyle(.tint)

            if let abilityScoreIncreaseEntry = species.abilityScoreIncreaseEntry {
                Stat("Ability Scores:", "\(entry: abilityScoreIncreaseEntry, style: markupStyle, locale: locale)")
            } else if !species.printedAbilityScoreIncreases.isEmpty {
                Stat(
                    "Ability Scores:",
                    "\(species.printedAbilityScoreIncreases, format: .abilityScoreIncreases(memberStyle: .abilityScoreIncrease(width: .narrow)), style: markupStyle, locale: locale)",
                )
            }

            // The 2014 books only give the type of a species that isn't humanoid.
            if let typeEntry = species.typeEntry {
                Stat("Creature Type:", "\(entry: typeEntry, style: markupStyle, locale: locale)")
            } else if let types = species.types, types != [.humanoid] {
                Stat("Creature Type:", "\(types, style: markupStyle, locale: locale)")
            }

            if let sizeEntry = species.sizeEntry {
                Stat("Size:", "\(entry: sizeEntry, style: markupStyle, locale: locale)")
            } else if let sizes = species.sizes {
                Stat("Size:", "\(sizes, style: markupStyle, locale: locale)")
            }

            if let speedEntry = species.speedEntry {
                Stat("Speed:", "\(entry: speedEntry, style: markupStyle, locale: locale)")
            } else if let speeds = species.speeds {
                Stat(
                    "Speed:",
                    "\(speeds, format: .speeds(case: .lowercased, unit: .full), style: markupStyle, locale: locale)",
                )
            }
        }
        .idealHeight()
    }
}

#Preview {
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
        LegacySpeciesStats(species: species)
            .tint(.statBlock)
            .padding()
    }
}
