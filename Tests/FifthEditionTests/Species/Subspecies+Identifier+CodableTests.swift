//
//  Subspecies+Identifier+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SubspeciesIdentifierCodableTests {
    @Test
    func `Identifier`() throws {
        try testCodable(
            json: """
            "Mark of Warding|Dwarf|PHB|ERLW"
            """,
            value: Subspecies.Identifier("Mark of Warding", species: "Dwarf|PHB", source: "ERLW"),
        )
    }

    @Test
    func `Identifier as an object`() throws {
        try testCodable(
            json: """
            {
                "name": "Hill",
                "source": "PHB",
                "raceName": "Dwarf",
                "raceSource": "PHB"
            }
            """,
            value: Subspecies.Identifier("Hill", species: "Dwarf|PHB", source: "PHB"),
            encodedJson: """
            "Hill|Dwarf|PHB|PHB"
            """,
        )
    }

    @Test
    func `Identifier without a name has that of its species`() throws {
        try testCodable(
            json: """
            {
                "source": "PHB",
                "raceName": "Dragonborn",
                "raceSource": "PHB"
            }
            """,
            value: Subspecies.Identifier("Dragonborn", species: "Dragonborn|PHB", source: "PHB"),
            encodedJson: """
            "Dragonborn|Dragonborn|PHB|PHB"
            """,
        )
    }

    @Test
    func `Decoding an invalid identifier throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Subspecies.Identifier.self, from: Data(#""Hill|PHB""#.utf8))
        }
    }
}
