//
//  CharacterClassTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct CharacterClassTests {
    /// Class that hasn't been reprinted and doesn't say its edition.
    static let barbarian = CharacterClass(
        name: "Barbarian",
        source: "XPHB",
    )

    @Test
    func `edition is modern unless reprinted`() {
        #expect(Self.barbarian.edition == .modern)
    }

    @Test
    func `edition is legacy when reprinted`() {
        var characterClass = Self.barbarian
        characterClass.reprintedAs = ["Barbarian|XPHB"]
        #expect(characterClass.edition == .legacy)
    }

    @Test
    func `edition is legacy when reprinted without saying where`() {
        var characterClass = Self.barbarian
        characterClass.hasReprint = true
        #expect(characterClass.edition == .legacy)
    }

    @Test
    func `edition can be set`() {
        var characterClass = Self.barbarian
        characterClass.edition = .legacy
        #expect(characterClass.edition == .legacy)
    }
}
