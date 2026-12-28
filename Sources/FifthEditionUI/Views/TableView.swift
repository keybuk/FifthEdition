//
//  TableView.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import SwiftUI

/// View displaying a published table, or a group of tables of encounters or names.
///
/// A ``TableView`` displays the name of the table or group, followed by its content, which is either a single table or
/// several. A caption is left out when it only repeats the name.
/// ```swift
/// ForEach(tables.tables, id: \.uid) { table in
///     TableView(table: table)
/// }
///
/// ForEach(encounterTables.groups, id: \.uid) { group in
///     TableView(group: group)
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
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Table or group to display.
    private let content: Content

    /// Creates a view of a published table.
    /// - Parameter table: Table to display.
    public init(table: FifthEdition.Table) {
        content = .table(table)
    }

    /// Creates a view of a group of tables of encounters.
    /// - Parameter group: Group to display.
    public init(group: EncounterTableGroup) {
        content = .encounters(group)
    }

    /// Creates a view of a group of tables of names.
    /// - Parameter group: Group to display.
    public init(group: NameTableGroup) {
        content = .names(group)
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("\(name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontWeight(.bold)
                .foregroundStyle(.tint)

            ForEach(contentTables.indices, id: \.self) { index in
                EntryTable(contentTables[index])
            }
        }
        .idealHeight()
    }

    /// Name of the table or group.
    private var name: String {
        switch content {
        case let .encounters(group): group.name
        case let .names(group): group.name
        case let .table(table): table.name
        }
    }

    /// Tables of the content, without captions that repeat the name.
    private var contentTables: [Entry.Table] {
        let tables = switch content {
        case let .encounters(group):
            group.printedTables(locale: locale)
        case let .names(group):
            group.printedTables(locale: locale)
        case let .table(table):
            switch table.content {
            case let .table(table): [table]
            case let .tableGroup(tables): tables
            }
        }
        return tables.map { contentTable in
            var contentTable = contentTable
            if contentTable.caption == name {
                contentTable.caption = nil
            }
            return contentTable
        }
    }
}

private extension TableView {
    /// Table or group that a view displays.
    enum Content {
        /// Group of tables of encounters.
        case encounters(EncounterTableGroup)

        /// Group of tables of names.
        case names(NameTableGroup)

        /// Published table.
        case table(FifthEdition.Table)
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

#Preview("Encounters") {
    let group = EncounterTableGroup(
        name: "Wildspace Encounters",
        source: "BAM",
        tables: [
            .init(
                dice: .dice(.d100),
                hasAttitudes: true,
                rows: [
                    .init(
                        rolls: 1...50,
                        encounter: "{@dice 1d4} {@creature space guppy|BAM|space guppies}*",
                        attitude: "{@dice 1d6 + 4}",
                    ),
                    .init(rolls: 51...100, encounter: "An abandoned ship"),
                ],
                footnotes: ["Creatures marked with an asterisk (*) appear in this book."],
            ),
        ],
    )

    ScrollView {
        TableView(group: group)
            .tint(.legacyStatBlock)
            .padding()
    }
}

#Preview("Encounters by Level") {
    let rows: [EncounterTable.Row] = [
        .init(rolls: 1...99, encounter: "{@dice 1d6} {@creature giant owl|MM|giant owls}"),
        .init(rolls: 100...100, encounter: "1 {@creature young white dragon|MM}"),
    ]
    let group = EncounterTableGroup(
        name: "Arctic",
        source: "XGE",
        tables: [
            .init(levels: 1...4, dice: .dice(.d100), rows: rows),
            .init(levels: 5...10, dice: .dice(.d100), rows: rows),
        ],
    )

    ScrollView {
        TableView(group: group)
            .tint(.legacyStatBlock)
            .padding()
    }
}

#Preview("Names") {
    let group = NameTableGroup(
        name: "Dragonborn",
        source: "XGE",
        tables: [
            .init(
                option: "Female",
                dice: .dice(.d100),
                rows: [.init(rolls: 1...50, name: "Akra"), .init(rolls: 51...100, name: "Aasathra")],
            ),
            .init(
                option: "Clan",
                dice: .dice(.d100),
                rows: [.init(rolls: 1...50, name: "Akambherylliax"), .init(rolls: 51...100, name: "Argenthrixus")],
            ),
        ],
    )

    ScrollView {
        TableView(group: group)
            .tint(.legacyStatBlock)
            .padding()
    }
}
