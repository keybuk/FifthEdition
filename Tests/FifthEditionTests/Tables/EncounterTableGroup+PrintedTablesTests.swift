//
//  EncounterTableGroup+PrintedTablesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EncounterTableGroupPrintedTablesTests {
    static let locale = Locale(identifier: "en_US")

    /// Returns the caption of a table of a group.
    /// - Parameters:
    ///   - table: Table of the group.
    ///   - name: Name of the group.
    /// - Returns: Caption of the table as it is read, `nil` when it has none.
    static func caption(of table: EncounterTable, in name: String) -> String? {
        EncounterTableGroup(name: name, source: "HB", tables: [table]).printedTables(locale: locale).first?.caption
    }

    @Test(arguments: [
        ("Arctic", EncounterTable(rows: []), "Arctic Encounters"),
        ("Arctic", EncounterTable(levels: 1...4, rows: []), "Arctic Encounters (Levels 1–4)"),
        ("Arctic", EncounterTable(levels: 5...5, rows: []), "Arctic Encounters (Level 5)"),
        ("Planar Encounters", EncounterTable(captionPrefix: "Chaotic", rows: []), "Chaotic Planar Encounters"),
        ("Sigil", EncounterTable(captionSuffix: "Undersigil", rows: []), "Sigil Undersigil Encounters"),
        ("Forgotten Realms", EncounterTable(caption: "Wilderness", levels: 1...4, rows: []), "Wilderness (Levels 1–4)"),
    ])
    func `Caption is made from the name of the group`(name: String, table: EncounterTable, caption: String) {
        #expect(Self.caption(of: table, in: name) == caption)
    }

    @Test
    func `Percentile rolls have two digits`() {
        let group = EncounterTableGroup(
            name: "Arctic",
            source: "XGE",
            tables: [
                .init(
                    dice: .dice(.d100),
                    rows: [
                        .init(rolls: 1...1, encounter: "1 {@creature giant owl|MM}"),
                        .init(rolls: 2...99, encounter: "Snow"),
                        .init(rolls: 100...100, encounter: "1 {@creature young white dragon|MM}"),
                    ],
                ),
            ],
        )
        #expect(group.printedTables(locale: Self.locale) == [
            .init(
                caption: "Arctic Encounters",
                colLabels: [.string("{@dice 1d100|d100}"), .string("Encounter")],
                colStyles: ["col-2 text-center", "col-10"],
                rows: [
                    .cells([.tableCell(.init(roll: .exact(1, pad: true))), "1 {@creature giant owl|MM}"]),
                    .cells([.tableCell(.init(roll: .range(min: 2, max: 99, pad: true))), "Snow"]),
                    .cells([.tableCell(.init(roll: .exact(0, pad: true))), "1 {@creature young white dragon|MM}"]),
                ],
            ),
        ])
    }

    @Test
    func `Attitudes have a column of their own`() {
        let group = EncounterTableGroup(
            name: "Ship",
            source: "BAM",
            tables: [
                .init(
                    page: 7,
                    dice: .dice(.d12) + .dice(.d8),
                    hasAttitudes: true,
                    rows: [
                        .init(rolls: 2...10, encounter: "Bombard*", attitude: "{@dice 1d12}"),
                        .init(rolls: 11...20, encounter: "An abandoned ship"),
                    ],
                    footnotes: ["Creatures marked with an asterisk (*) appear in this book."],
                ),
            ],
        )
        #expect(group.printedTables(locale: Self.locale) == [
            .init(
                page: 7,
                caption: "Ship Encounters",
                colLabels: [.string("{@dice 1d12 + 1d8|d12 + d8}"), .string("Encounter"), .string("Attitude")],
                colStyles: ["col-2 text-center", "col-8", "col-2 text-center"],
                rows: [
                    .cells([.tableCell(.init(roll: .range(min: 2, max: 10))), "Bombard*", "{@dice 1d12}"]),
                    .cells([.tableCell(.init(roll: .range(min: 11, max: 20))), "An abandoned ship", "—"]),
                ],
                footnotes: ["Creatures marked with an asterisk (*) appear in this book."],
            ),
        ])
    }
}
