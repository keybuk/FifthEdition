//
//  TextChangeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct TextChangeTests {
    @Test
    func `nested reaches every property`() {
        let change = TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])
        #expect(change.nested == .replace(Replacement("wolf", replacement: "dog"), in: Set(TextProperty.allCases)))
    }

    @Test
    func `nested leaves other changes as they are`() {
        #expect(TextChange.addToHit(2).nested == .addToHit(2))
    }

    @Test
    func `changes(_:) is true for the properties of a replacement`() {
        let change = TextChange.replace(Replacement("wolf", replacement: "dog"))
        #expect(change.changes(.entries))
        #expect(change.changes(.text))
        #expect(change.changes(.name) == false)
    }

    @Test
    func `changes(_:) is true for every property of other changes`() {
        #expect(TextChange.addToDC(1).changes(.name))
    }
}
