//
//  Adventure+Level+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct AdventureLevelFormatStyleTests {
    @Test
    func `Range of levels`() {
        let formatted = Adventure.Level.range(1...5).formatted()
        #expect(formatted == "Levels 1–5")
    }

    @Test
    func `Single level`() {
        let formatted = Adventure.Level.range(4...4).formatted(.adventureLevel(label: .shown))
        #expect(formatted == "Level 4")
    }

    @Test
    func `Range of levels without label`() {
        let formatted = Adventure.Level.range(1...5).formatted(.adventureLevel(label: .hidden))
        #expect(formatted == "1–5")
    }

    @Test
    func `Single level without label`() {
        let formatted = Adventure.Level.range(4...4).formatted(.adventureLevel(label: .hidden))
        #expect(formatted == "4")
    }

    @Test(arguments: Adventure.Level.FormatStyle.Label.allCases)
    func `Special levels`(label: Adventure.Level.FormatStyle.Label) {
        let formatted = Adventure.Level.special("Any level").formatted(.adventureLevel(label: label))
        #expect(formatted == "Any level")
    }

    @Test
    func `Attributed levels hold their value`() {
        let formatted = Adventure.Level.range(1...5).formatted(.adventureLevel().attributed)
        #expect(formatted.adventureLevel == .range(1...5))
    }
}
