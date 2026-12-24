//
//  Item+Dimensions+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemDimensionsFormatStyleTests {
    @Test
    func `Dimensions`() {
        let formatted = Item.Dimensions(length: 5, width: 2, thickness: 0.5).formatted()
        #expect(formatted == "5 in. long × 2 in. wide × ½ in. thick")
    }

    @Test
    func `Some of the dimensions`() {
        let formatted = Item.Dimensions(length: 5).formatted()
        #expect(formatted == "5 in. long")
    }
}
