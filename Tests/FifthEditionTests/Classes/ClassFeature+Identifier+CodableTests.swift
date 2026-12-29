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
    func `Decoding an invalid identifier throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ClassFeature.Identifier.self, from: Data(#""Rage|Barbarian""#.utf8))
        }
    }
}
