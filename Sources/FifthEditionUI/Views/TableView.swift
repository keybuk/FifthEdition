//
//  TableView.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import SwiftUI

/// View displaying a published table.
///
/// A ``TableView`` displays the name of the table, followed by its content, which is either a single table or a group
/// of them. A caption is left out when it only repeats the name.
/// ```swift
/// ForEach(tables.tables, id: \.uid) { table in
///     TableView(table: table)
/// }
/// ```
///
/// The table fills the width it has, and scrolls sideways when that is too narrow to read.
///
/// ## Styling
/// The name and the stripes of alternate rows use the active ``tint(_:)`` color. Entries in the cells follow the
/// styling of ``EntryView``, with inline markup displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``.
public struct TableView: View {
    /// Table to display.
    private let table: FifthEdition.Table

    /// Creates a view of a published table.
    /// - Parameter table: Table to display.
    public init(table: FifthEdition.Table) {
        self.table = table
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("\(table.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontWeight(.bold)
                .foregroundStyle(.tint)

            ForEach(contentTables.indices, id: \.self) { index in
                EntryTable(contentTables[index])
            }
        }
        .idealHeight()
    }

    /// Tables of the content, without captions that repeat the name.
    private var contentTables: [Entry.Table] {
        let tables = switch table.content {
        case let .table(table): [table]
        case let .tableGroup(tables): tables
        }
        return tables.map { contentTable in
            var contentTable = contentTable
            if contentTable.caption == table.name {
                contentTable.caption = nil
            }
            return contentTable
        }
    }
}

#Preview("Table") {
    let table = FifthEdition.Table(
        name: "Major Adaptations",
        source: "GGR",
        content: .table(.init(
            caption: "Major Adaptations",
            colLabels: [.string("{@dice d8}"), .string("Major Adaptation")],
            colStyles: ["col-2 text-center", "col-10"],
            rows: [
                .cells(["1", "{@b Grasping Tentacles.} One of your arms becomes a mass of writhing tentacles."]),
                .cells(["2", "{@b Carapace.} Your skin is covered by a thick, chitinous shell."]),
                .cells(["3", "{@b Acid Spit.} You spit acid that deals {@damage 2d10} damage."]),
            ],
        )),
    )

    ScrollView {
        TableView(table: table)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Table Group") {
    let table = FifthEdition.Table(
        name: "Travel Pace",
        source: "XPHB",
        content: .tableGroup([
            .init(
                caption: "On Foot",
                colLabels: [.string("Pace"), .string("Hour"), .string("Day")],
                colStyles: ["col-4", "col-4 text-center", "col-4 text-center"],
                rows: [.cells(["Fast", "4 miles", "30 miles"]), .cells(["Slow", "2 miles", "18 miles"])],
            ),
            .init(
                caption: "Mounted",
                colLabels: [.string("Pace"), .string("Hour"), .string("Day")],
                colStyles: ["col-4", "col-4 text-center", "col-4 text-center"],
                rows: [.cells(["Fast", "8 miles", "60 miles"]), .cells(["Slow", "4 miles", "36 miles"])],
            ),
        ]),
    )

    ScrollView {
        TableView(table: table)
            .tint(.legacyStatBlock)
            .padding()
    }
}
