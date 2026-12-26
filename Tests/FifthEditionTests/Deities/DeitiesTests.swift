//
//  DeitiesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Testing
@testable import FifthEdition

struct DeitiesCodableTests {
    @Test
    func `Deities with deities`() throws {
        try testCodable(
            json: """
            {
                "deity": [
                    {
                        "name": "Tyr",
                        "pantheon": "Norse",
                        "source": "PHB"
                    }
                ]
            }
            """,
            value: [Deity(name: "Tyr", source: "PHB", pantheon: .norse)] as Deities,
        )
    }
}
