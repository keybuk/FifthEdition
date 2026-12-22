//
//  TextChange+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct TextChangeChangeableTests {
    @Test
    func `applying(_:) changes the text of a replacement`() throws {
        let change = TextChange.replace(Replacement("wolf", replacement: "{@hit 1}"), in: [.name])
        #expect(try change.applying(.addToHit(1)) ==
            .replace(Replacement("wolf", replacement: "{@hit 2}"), in: [.name]))
    }

    @Test
    func `applying(_:) leaves other changes as they are`() throws {
        #expect(try TextChange.addToHit(1).applying(.addToHit(1)) == .addToHit(1))
    }

    @Test
    func `init(_:) is the text change`() {
        #expect(TextChange(.addToDC(2)) == .addToDC(2))
    }
}
