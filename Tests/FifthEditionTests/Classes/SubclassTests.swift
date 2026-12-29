//
//  SubclassTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct SubclassTests {
    /// Subclass that hasn't been reprinted and doesn't say its edition.
    static let berserker = Subclass(
        name: "Path of the Berserker",
        shortName: "Berserker",
        source: "XPHB",
        characterClass: "Barbarian|XPHB",
    )

    @Test
    func `edition is modern unless reprinted`() {
        #expect(Self.berserker.edition == .modern)
    }

    @Test
    func `edition is legacy when reprinted`() {
        var subclass = Self.berserker
        subclass.reprintedAs = ["Berserker|Barbarian|XPHB|XPHB"]
        #expect(subclass.edition == .legacy)
    }

    @Test
    func `edition is legacy when reprinted without saying where`() {
        var subclass = Self.berserker
        subclass.hasReprint = true
        #expect(subclass.edition == .legacy)
    }

    @Test
    func `edition can be set`() {
        var subclass = Self.berserker
        subclass.edition = .legacy
        #expect(subclass.edition == .legacy)
    }
}
