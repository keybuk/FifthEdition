//
//  FluffIdentifier+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct FluffIdentifierCodableTests {
    @Test
    func `Identifier`() throws {
        try testCodable(
            json: #"{"name": "Goblin", "source": "MM"}"#,
            value: FluffIdentifier("Goblin", source: "MM"),
        )
    }

    @Test
    func `Identifier of a subclass`() throws {
        try testCodable(
            json: """
            {"shortName": "Berserker", "source": "XPHB", "className": "Barbarian", "classSource": "XPHB"}
            """,
            value: FluffIdentifier("Berserker", parent: "Barbarian|XPHB", source: "XPHB"),
        )
    }

    @Test
    func `Identifier of a subclass uses its short name`() throws {
        let json = """
        {
            "name": "Path of the Berserker",
            "shortName": "Berserker",
            "source": "XPHB",
            "className": "Barbarian",
            "classSource": "XPHB"
        }
        """
        let identifier = try JSONDecoder().decode(FluffIdentifier.self, from: Data(json.utf8))
        #expect(identifier == FluffIdentifier("Berserker", parent: "Barbarian|XPHB", source: "XPHB"))
    }

    @Test
    func `Identifier without a source throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(FluffIdentifier.self, from: Data(#"{"name": "Goblin"}"#.utf8))
        }
    }
}
