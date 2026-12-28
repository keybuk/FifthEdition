//
//  TableDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying a table, or a group of them, with rolls that can be made.
struct TableDetail: View {
    /// View of the table or group.
    private let content: TableView

    /// Creates a view of a table.
    /// - Parameter table: Table to display.
    init(table: FifthEdition.Table) {
        content = TableView(table: table)
    }

    /// Creates a view of a group of encounter tables.
    /// - Parameter group: Group to display.
    init(group: EncounterTableGroup) {
        content = TableView(group: group)
    }

    /// Creates a view of a group of name tables.
    /// - Parameter group: Group to display.
    init(group: NameTableGroup) {
        content = TableView(group: group)
    }

    var body: some View {
        content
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
