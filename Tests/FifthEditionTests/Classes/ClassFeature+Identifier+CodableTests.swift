//
//  ClassFeature+Identifier+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ClassFeatureIdentifierCodableTests {
    @Test
    func `Identifier`() throws {
        try testCodable(
            json: """
            "Rage|Barbarian|XPHB|1"
            """,
            value: ClassFeature.Identifier("Rage", characterClass: "Barbarian|XPHB", level: 1, source: "XPHB"),
        )
    }

    @Test
    func `Identifier as an object`() throws {
        try testCodable(
            json: """
            {
                "name": "Primal Knowledge",
                "className": "Barbarian",
                "classSource": "PHB",
                "level": 3,
                "source": "TCE"
            }
            """,
            value: ClassFeature.Identifier(
                "Primal Knowledge",
                characterClass: "Barbarian|PHB",
                level: 3,
                source: "TCE",
            ),
            encodedJson: """
            "Primal Knowledge|Barbarian||3|TCE"
            """,
        )
    }

    @Test
    func `Decoding an invalid identifier throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ClassFeature.Identifier.self, from: Data(#""Rage|Barbarian""#.utf8))
        }
    }
}
