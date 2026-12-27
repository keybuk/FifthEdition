//
//  BastionFacility+HirelingCount+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct BastionFacilityHirelingCountCodableTests {
    @Test
    func `Exact number`() throws {
        try testCodable(
            json: """
            {
                "exact": 4
            }
            """,
            value: BastionFacility.HirelingCount(.exact(4)),
        )
    }

    @Test
    func `Exact number for a size`() throws {
        try testCodable(
            json: """
            {
                "exact": 2,
                "space": "vast"
            }
            """,
            value: BastionFacility.HirelingCount(.exact(2), space: .vast),
        )
    }

    @Test
    func `Least number`() throws {
        try testCodable(
            json: """
            {
                "min": 2
            }
            """,
            value: BastionFacility.HirelingCount(.atLeast(2)),
        )
    }

    @Test
    func `Range of numbers`() throws {
        try testCodable(
            json: """
            {
                "min": 1,
                "max": 3,
                "space": "roomy"
            }
            """,
            value: BastionFacility.HirelingCount(.range(1...3), space: .roomy),
        )
    }

    @Test(arguments: ["{}", #"{"min": 3, "max": 1}"#])
    func `Decoding throws without a valid number`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(BastionFacility.HirelingCount.self, from: Data(json.utf8))
        }
    }
}
