//
//  PsionicDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the type and description of a psionic, with rolls that can be made.
struct PsionicDetail: View {
    /// Psionic to display.
    private let psionic: Psionic

    /// Creates a view of a psionic.
    /// - Parameter psionic: Psionic to display.
    init(psionic: Psionic) {
        self.psionic = psionic
    }

    var body: some View {
        VStack(alignment: .leading) {
            PsionicStats(psionic: psionic)
            PsionicEntries(psionic: psionic)
        }
        .statBlockStyle(edition: psionic.edition)
    }
}

#Preview {
    ScrollView {
        PsionicDetail(psionic: Psionic(
            name: "Crown of Despair",
            source: "UATheMysticClass",
            type: .discipline,
            order: .avatar,
            entries: ["You have learned to harvest seeds of despair in a creature's psyche."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
