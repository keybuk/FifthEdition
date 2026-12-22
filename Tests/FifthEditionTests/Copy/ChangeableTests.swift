//
//  ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct ChangeableTests {
    @Test
    func `apply(_:) changes the value`() throws {
        var text = "The wolf bites."
        try text.apply(.replace(Replacement("wolf", replacement: "dog")))
        #expect(text == "The dog bites.")
    }
}
