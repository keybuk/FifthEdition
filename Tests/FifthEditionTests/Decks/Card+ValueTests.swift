//
//  Card+ValueTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct CardValueTests {
    @Test
    func `Value from integer literal has no name`() {
        #expect(4 as Card.Value == Card.Value(4, name: nil))
    }

    @Test
    func `Values with different names are not equal`() {
        #expect(Card.Value(1, name: "Ace") != 1)
    }
}
