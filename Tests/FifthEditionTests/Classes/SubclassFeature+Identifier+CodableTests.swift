//
//  SubclassFeature+Identifier+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SubclassFeatureIdentifierCodableTests {
    @Test
    func `Identifier`() throws {
        try testCodable(
            json: """
            "Frenzy|Barbarian|XPHB|Berserker|XPHB|3"
            """,
            value: SubclassFeature.Identifier(
                "Frenzy",
                subclass: "Berserker|Barbarian|XPHB|XPHB",
                level: 3,
                source: "XPHB",
            ),
        )
    }

    @Test
    func `Identifier as an object`() throws {
        try testCodable(
            json: """
            {
                "name": "Blessed Strikes",
                "className": "Cleric",
                "classSource": "PHB",
                "subclassShortName": "Knowledge",
                "subclassSource": "PHB",
                "level": 8,
                "source": "TCE"
            }
            """,
            value: SubclassFeature.Identifier("Blessed Strikes", subclass: "Knowledge|Cleric", level: 8, source: "TCE"),
            encodedJson: """
            "Blessed Strikes|Cleric||Knowledge||8|TCE"
            """,
        )
    }

    @Test
    func `Decoding an invalid identifier throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(SubclassFeature.Identifier.self, from: Data(#""Frenzy|Barbarian||1""#.utf8))
        }
    }
}
