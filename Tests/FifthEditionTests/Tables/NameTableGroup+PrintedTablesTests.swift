//
//  NameTableGroup+PrintedTablesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct NameTableGroupPrintedTablesTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `Caption says whose names the table has`() {
        let group = NameTableGroup(
            name: "Dragonborn",
            source: "XGE",
            tables: [
                .init(
                    option: "Female",
                    dice: .dice(.d100),
                    rows: [.init(rolls: 1...50, name: "Akra"), .init(rolls: 51...100, name: "Aasathra")],
                ),
                .init(option: "Clan", dice: .dice(.d6), rows: [.init(rolls: 1...6, name: "Akambherylliax")]),
            ],
        )
        #expect(group.printedTables(locale: Self.locale) == [
            .init(
                caption: "Dragonborn Names – Female",
                colLabels: [.string("{@dice 1d100|d100}"), .string("Name")],
                colStyles: ["col-2 text-center", "col-10"],
                rows: [
                    .cells([.tableCell(.init(roll: .range(min: 1, max: 50, pad: true))), "Akra"]),
                    .cells([.tableCell(.init(roll: .range(min: 51, max: 0, pad: true))), "Aasathra"]),
                ],
            ),
            .init(
                caption: "Dragonborn Names – Clan",
                colLabels: [.string("{@dice 1d6|d6}"), .string("Name")],
                colStyles: ["col-2 text-center", "col-10"],
                rows: [.cells([.tableCell(.init(roll: .range(min: 1, max: 6))), "Akambherylliax"])],
            ),
        ])
    }
}
