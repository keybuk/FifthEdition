//
//  ModernSpeciesStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a modern species' stats.
///
/// A ``ModernSpeciesStats`` view displays the ability scores, creature type, size, and speed of a modern species, in
/// the format used in the 2024 5.5e edition books.
///
/// ## Styling
/// The species' name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be
/// used to apply the standard coloring to these elements while still using the primary UI color for the values for
/// higher contrast on a display:
/// ```swift
/// ModernSpeciesStats(species: species)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct ModernSpeciesStats: View {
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
        VStack(alignment: .leading) {
            Text("\(species.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontWeight(.bold)
                .foregroundStyle(.tint)

            if let abilityScoreIncreaseEntry = species.abilityScoreIncreaseEntry {
                Stat("Ability Scores:", "\(entry: abilityScoreIncreaseEntry, style: markupStyle, locale: locale)")
            } else if !species.printedAbilityScoreIncreases.isEmpty {
                Stat(
                    "Ability Scores:",
                    "\(species.printedAbilityScoreIncreases, format: .abilityScoreIncreases(memberStyle: .abilityScoreIncrease(width: .narrow)), style: markupStyle, locale: locale)",
                )
            }

            if let typeEntry = species.typeEntry {
                Stat("Creature Type:", "\(entry: typeEntry, style: markupStyle, locale: locale)")
            } else {
                Stat("Creature Type:", "\(species.types ?? [.humanoid], style: markupStyle, locale: locale)")
            }

            if let sizeEntry = species.sizeEntry {
                Stat("Size:", "\(entry: sizeEntry, style: markupStyle, locale: locale)")
            } else if let sizes = species.sizes {
                Stat("Size:", "\(sizes, style: markupStyle, locale: locale)")
            }

            if let speedEntry = species.speedEntry {
                Stat("Speed:", "\(entry: speedEntry, style: markupStyle, locale: locale)")
            } else if let speeds = species.speeds {
                Stat("Speed:", "\(speeds, format: .speeds(unit: .full), style: markupStyle, locale: locale)")
            }
        }
        .idealHeight()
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
        entries: [],
    )

    ScrollView {
        ModernSpeciesStats(species: species)
            .tint(.statBlock)
            .padding()
    }
}
