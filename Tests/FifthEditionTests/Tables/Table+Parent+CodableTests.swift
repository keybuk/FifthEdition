//
//  Table+Parent+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation
import Testing
@testable import FifthEdition

struct TableParentCodableTests {
    @Test
    func `Content`() throws {
        try testCodable(
            json: """
            {
                "prop": "spell",
                "uid": "Confusion|XPHB"
            }
            """,
            value: Table.Parent.content(.spell, "Confusion|XPHB"),
        )
    }

    @Test
    func `Subclass`() throws {
        try testCodable(
            json: """
            {
                "prop": "subclass",
                "uid": "Wild Magic|Barbarian|XPHB|HB"
            }
            """,
            value: Table.Parent.subclass("Wild Magic|Barbarian|XPHB|HB"),
        )
    }

    @Test
    func `Identifier without a source throws`() {
        let json = #"{"prop": "spell", "uid": "Confusion"}"#
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Table.Parent.self, from: Data(json.utf8))
        }
    }
}
