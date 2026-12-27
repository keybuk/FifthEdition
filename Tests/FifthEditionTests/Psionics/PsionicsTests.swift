//
//  PsionicsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Testing
@testable import FifthEdition

struct PsionicsCodableTests {
    @Test
    func `Psionics with psionics`() throws {
        try testCodable(
            json: """
            {
                "psionic": [
                    {
                        "name": "Beacon",
                        "source": "UATheMysticClass",
                        "type": "T"
                    }
                ]
            }
            """,
            value: Psionics(psionics: [Psionic(name: "Beacon", source: "UATheMysticClass", type: .talent)]),
        )
    }
}
