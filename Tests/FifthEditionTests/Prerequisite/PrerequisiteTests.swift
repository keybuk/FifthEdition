//
//  PrerequisiteTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct PrerequisiteLevelTests {
    @Test
    func `Integer literal is a level in any class`() {
        let level: Prerequisite.Level = 4
        #expect(level == Prerequisite.Level(4))
        #expect(level.class == nil)
    }
}

struct PrerequisiteOtherTests {
    @Test
    func `String literal is the text`() {
        let other: Prerequisite.Other = "No other dragonmark"
        #expect(other == Prerequisite.Other("No other dragonmark"))
        #expect(other.summary == nil)
    }
}

struct PrerequisiteSpellcastingFocusTests {
    @Test
    func `Focuses are sorted by name`() {
        let focuses: Set<Prerequisite.SpellcastingFocus> = [.tool, .holySymbol, .arcane, .druidic]
        #expect(focuses.sorted() == [.arcane, .druidic, .holySymbol, .tool])
    }
}
