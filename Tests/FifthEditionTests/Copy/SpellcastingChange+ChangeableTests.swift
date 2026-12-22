//
//  SpellcastingChange+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Testing
@testable import FifthEdition

struct SpellcastingChangeChangeableTests {
    @Test
    func `applying(_:) changes a text change`() throws {
        let change = SpellcastingChange.text(.replace(Replacement("wolf", replacement: "{@hit 1}")))
        #expect(try change.applying(.addToHit(1)) == .text(.replace(Replacement("wolf", replacement: "{@hit 2}"))))
    }

    @Test
    func `applying(_:) leaves spell changes as they are`() throws {
        let change = SpellcastingChange.append([.will: [.always: ["{@spell darkness}"]]])
        #expect(try change.applying(.addToHit(1)) == change)
    }
}
