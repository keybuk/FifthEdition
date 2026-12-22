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
    func `nested reaches every field`() {
        let change = TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])
        #expect(change.nested == .replace(Replacement("wolf", replacement: "dog"), in: Set(TextField.allCases)))
    }

    @Test
    func `nested leaves other changes as they are`() {
        #expect(TextChange.addToHit(2).nested == .addToHit(2))
    }

    @Test
    func `reaches(_:) is true for the fields of a replacement`() {
        let change = TextChange.replace(Replacement("wolf", replacement: "dog"))
        #expect(change.reaches(.entries))
        #expect(change.reaches(.text))
        #expect(change.reaches(.name) == false)
    }

    @Test
    func `reaches(_:) is true for every field of other changes`() {
        #expect(TextChange.addToDC(1).reaches(.name))
    }
}
