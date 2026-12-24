//
//  Item+WeaponRange+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ItemWeaponRangeCodableTests {
    @Test
    func `Normal and long range`() throws {
        try testCodable(json: "\"1000/4000\"", value: Item.WeaponRange(1000, long: 4000))
    }

    @Test
    func `Normal range only`() throws {
        try testCodable(json: "\"1200\"", value: Item.WeaponRange(1200))
    }

    @Test(arguments: ["", "far", "20/", "20/60/90"])
    func `Unknown range`(string: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Item.WeaponRange.self, from: Data("\"\(string)\"".utf8))
        }
    }
}
