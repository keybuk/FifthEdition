//
//  Entry+Table+Cell+Roll+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryTableCellRollFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let rolls: [(Entry.Table.Cell.Roll, String)] = [
        (.exact(7), "7"),
        (.exact(7, pad: false), "7"),
        (.exact(7, pad: true), "07"),
        (.exact(0, pad: true), "00"),
        (.exact(12, pad: true), "12"),
        (.exact(1000), "1000"),
        (.range(min: 1, max: 4), "1–4"),
        (.range(min: 1, max: 4, pad: true), "01–04"),
        (.range(min: 97, max: 0, pad: true), "97–00"),
        (.range(min: 97, max: 100), "97–100"),
    ]

    @Test(arguments: rolls)
    func `tableRoll formats a roll`(roll: Entry.Table.Cell.Roll, expected: String) {
        let formatter = Entry.Table.Cell.Roll.FormatStyle.tableRoll.locale(Self.locale)
        let formatted = formatter.format(roll)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(roll)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.tableRoll == roll)
    }
}
