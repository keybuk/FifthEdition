//
//  KeyedDecodingContainer+RollsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct KeyedDecodingContainerRollsTests {
    /// Decodes the rolls that match a row of a table.
    /// - Parameters:
    ///   - min: Lowest roll, as it is written.
    ///   - max: Highest roll, as it is written.
    /// - Returns: Rolls that match the row.
    /// - Throws: Any error from decoding.
    static func rolls(min: Int, max: Int) throws -> ClosedRange<Int> {
        let json = #"{"min": \#(min), "max": \#(max), "result": "Snow"}"#
        return try JSONDecoder().decode(EncounterTable.Row.self, from: Data(json.utf8)).rolls
    }

    @Test(arguments: [
        (1, 4, 1...4),
        (7, 7, 7...7),
        (97, 0, 97...100),
        (97, 100, 97...100),
        (0, 0, 100...100),
        (0, 5, 0...5),
    ])
    func `Zero is a roll of 100 when it is the highest`(min: Int, max: Int, rolls: ClosedRange<Int>) throws {
        #expect(try Self.rolls(min: min, max: max) == rolls)
    }

    @Test
    func `Rolls out of order throw`() {
        #expect(throws: DecodingError.self) {
            try Self.rolls(min: 5, max: 4)
        }
    }
}
