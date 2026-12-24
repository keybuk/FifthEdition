//
//  SpeciesDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the stats and description of a species, with rolls that can be made.
struct SpeciesDetail: View {
    /// Species to display.
    private let species: Species

    /// Creates a view of a species.
    /// - Parameter species: Species to display.
    init(species: Species) {
        self.species = species
    }

    var body: some View {
        VStack(alignment: .leading) {
            SpeciesStats(species: species)
            SpeciesEntries(species: species)
        }
        .statBlockStyle(edition: species.edition)
    }
}

#Preview {
    ScrollView {
        SpeciesDetail(species: Species(
            name: "Orc",
            source: "XPHB",
            entries: ["Orcs trace their creation to Gruumsh."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
