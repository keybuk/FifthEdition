//
//  Entry+Table+ColumnStyle+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import Testing
@testable import FifthEdition

struct EntryTableColumnStyleCodableTests {
    @Test(arguments: ["col-2 text-center", "col-10 SpideySense", ""])
    func `Column style as string`(rawValue: String) throws {
        try testCodable(
            json: """
            "\(rawValue)"
            """,
            value: Entry.Table.ColumnStyle(rawValue),
        )
    }
}
