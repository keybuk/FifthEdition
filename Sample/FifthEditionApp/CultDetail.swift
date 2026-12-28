//
//  CultDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the name and description of a cult, with rolls that can be made.
struct CultDetail: View {
    /// Cult to display.
    private let cult: Cult

    /// Creates a view of a cult.
    /// - Parameter cult: Cult to display.
    init(cult: Cult) {
        self.cult = cult
    }

    var body: some View {
        VStack(alignment: .leading) {
            CultStats(cult: cult)
            CultEntries(cult: cult)
        }
        .statBlockStyle(edition: cult.edition)
    }
}

#Preview {
    ScrollView {
        CultDetail(cult: Cult(
            name: "Cult of Zuggtmoy",
            source: "MPMM",
            type: .demonic,
            entries: ["Zuggtmoy's cultists are primarily mindless victims of her children's strange spores."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
