//
//  Subclass+Identifier+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SubclassIdentifierCodableTests {
    @Test
    func `Identifier`() throws {
        try testCodable(
            json: """
            "Berserker|Barbarian|XPHB|XPHB"
            """,
            value: Subclass.Identifier("Berserker", characterClass: "Barbarian|XPHB", source: "XPHB"),
        )
    }

    @Test
    func `Identifier as an object`() throws {
        try testCodable(
            json: """
            {
                "name": "Path of the Berserker",
                "shortName": "Berserker",
                "className": "Barbarian",
                "classSource": "PHB",
                "source": "PHB"
            }
            """,
            value: Subclass.Identifier("Berserker", characterClass: "Barbarian|PHB", source: "PHB"),
            encodedJson: """
            "Berserker|Barbarian"
            """,
        )
    }

    @Test
    func `Decoding an invalid identifier throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Subclass.Identifier.self, from: Data(#""Berserker""#.utf8))
        }
    }
}
