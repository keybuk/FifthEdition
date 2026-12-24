//
//  TableDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying a table, with rolls that can be made.
struct TableDetail: View {
    /// Table to display.
    private let table: FifthEdition.Table

    /// Creates a view of a table.
    /// - Parameter table: Table to display.
    init(table: FifthEdition.Table) {
        self.table = table
    }

    var body: some View {
        TableView(table: table)
            .rollPopover(dice: \.dice)
            .tint(.statBlock)
    }
}

#Preview {
    ScrollView {
        TableDetail(table: FifthEdition.Table(
            name: "Damage Types",
            source: "PHB",
            content: .table(.init(rows: [.cells(["{@b Acid}", "Corrosive liquids, digestive enzymes"])])),
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
