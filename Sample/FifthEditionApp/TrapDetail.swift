//
//  TrapDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the stats and description of a trap, with rolls that can be made.
struct TrapDetail: View {
    /// Trap to display.
    private let trap: Trap

    /// Creates a view of a trap.
    /// - Parameter trap: Trap to display.
    init(trap: Trap) {
        self.trap = trap
    }

    var body: some View {
        VStack(alignment: .leading) {
            TrapStats(trap: trap)
            TrapEntries(trap: trap)
        }
        .statBlockStyle(edition: trap.edition)
    }
}

#Preview {
    ScrollView {
        TrapDetail(trap: Trap(
            name: "Falling Net",
            source: "XDMG",
            type: .mechanical,
            entries: ["This trap uses a trip wire to release a net suspended from the ceiling."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
