//
//  TableBrowser.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import SwiftUI

/// View displaying a list of tables, with the table selected.
struct TableBrowser: View {
    /// Tables to list.
    private let groups: [SourceGroup<FifthEdition.Table>]

    /// Identity of the table selected.
    @Binding private var selection: UID?

    /// Creates a view of a list of tables.
    /// - Parameters:
    ///   - groups: Tables to list.
    ///   - selection: Identity of the table selected.
    init(groups: [SourceGroup<FifthEdition.Table>], selection: Binding<UID?>) {
        self.groups = groups
        _selection = selection
    }

    var body: some View {
        ContentBrowser(groups: groups, selection: $selection) { table in
            ContentRow(table)
        } detail: { table in
            TableDetail(table: table)
        }
    }
}

#Preview {
    @Previewable @State var selection: UID?

    TableBrowser(groups: [
        SourceGroup(contents: [
            FifthEdition.Table(
                name: "Damage Types",
                source: "PHB",
                page: 196,
                content: .table(.init(rows: [.cells(["{@b Acid}", "Corrosive liquids, digestive enzymes"])])),
            ),
        ], name: "Player’s Handbook (2014)", source: "PHB"),
    ], selection: $selection)
        .environment(Library())
        .environment(Navigation())
}
