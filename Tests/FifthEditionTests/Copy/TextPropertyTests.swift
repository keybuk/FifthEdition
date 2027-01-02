//
//  TextPropertyTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct TextPropertyTests {
    @Test
    func `defaults holds the value and its entries`() {
        #expect(TextProperty.defaults == [.caption, .entries, .footerEntries, .headerEntries, .text])
    }
}
