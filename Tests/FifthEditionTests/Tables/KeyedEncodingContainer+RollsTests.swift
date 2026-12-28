//
//  KeyedEncodingContainer+RollsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct KeyedEncodingContainerRollsTests {
    @Test(arguments: [
        (1...4, 1, 4),
        (97...100, 97, 0),
        (100...100, 0, 0),
    ])
    func `Roll of 100 is encoded as zero`(rolls: ClosedRange<Int>, min: Int, max: Int) throws {
        let data = try JSONEncoder().encode(EncounterTable.Row(rolls: rolls, encounter: "Snow"))
        let object = try #require(JSONSerialization.jsonObject(with: data) as? [String: Any])
        #expect(object["min"] as? Int == min)
        #expect(object["max"] as? Int == max)
    }

    @Test
    func `Range is encoded as it is`() throws {
        let data = try JSONEncoder().encode(IndividualTreasure.Row(rolls: 97...100, coins: [:]))
        let object = try #require(JSONSerialization.jsonObject(with: data) as? [String: Any])
        #expect(object["min"] as? Int == 97)
        #expect(object["max"] as? Int == 100)
    }
}
