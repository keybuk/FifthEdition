//
//  AdditionalFeats+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct AdditionalFeatsCodableTests {
    @Test
    func `Feat that is given`() throws {
        try testCodable(
            json: """
            {
                "magic initiate; cleric|xphb": true
            }
            """,
            value: AdditionalFeats(["magic initiate; cleric|xphb"]),
        )
    }

    @Test
    func `Any feat`() throws {
        try testCodable(
            json: """
            {
                "any": 1
            }
            """,
            value: AdditionalFeats(choices: [.init()]),
        )
    }

    @Test
    func `Any feat of a category`() throws {
        try testCodable(
            json: """
            {
                "anyFromCategory": {
                    "category": [
                        "O"
                    ]
                }
            }
            """,
            value: AdditionalFeats(choices: [.init(from: [.origin])]),
        )
    }

    @Test
    func `Any feats of a category`() throws {
        try testCodable(
            json: """
            {
                "anyFromCategory": {
                    "category": [
                        "O",
                        "G"
                    ],
                    "count": 2
                }
            }
            """,
            value: AdditionalFeats(choices: [.init(from: [.origin, .general], count: 2)]),
        )
    }

    @Test
    func `Unknown key throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(AdditionalFeats.self, from: Data(#"{"anyOrigin": 1}"#.utf8))
        }
    }
}
