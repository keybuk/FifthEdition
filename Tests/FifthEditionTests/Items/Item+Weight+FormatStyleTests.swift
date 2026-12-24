//
//  Item+Weight+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ItemWeightFormatStyleTests {
    @Test
    func `Weight`() {
        let formatted = Item.Weight.pounds(65).formatted()
        #expect(formatted == "65 lb.")
    }

    @Test
    func `Weight with a fraction`() {
        let formatted = Item.Weight.pounds(0.25).formatted()
        #expect(formatted == "¼ lb.")
    }

    @Test
    func `Small weight`() {
        let formatted = Item.Weight.pounds(0.05).formatted(.itemWeight.locale(Locale(identifier: "en_US")))
        #expect(formatted == "0.8 oz.")
    }

    @Test
    func `Weight with a note`() {
        let formatted = Item.Weight.pounds(5, note: "(full)").formatted()
        #expect(formatted == "5 lb. (full)")
    }

    @Test
    func `Weight that depends on another item`() {
        let formatted = Item.Weight.multiple(2).formatted()
        #expect(formatted == "base weight ×2")
    }
}
