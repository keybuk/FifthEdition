//
//  PublishedContentTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Testing
@testable import FifthEdition

struct PublishedContentTests {
    @Test
    func `edition is legacy when reprinted`() {
        let rules = Condition.Rules(name: "Blinded", source: "PHB", reprintedAs: ["Blinded|XPHB"], entries: [])
        #expect(rules.edition == .legacy)
    }

    @Test
    func `edition is modern when not reprinted`() {
        let rules = Condition.Rules(name: "Blinded", source: "XPHB", entries: [])
        #expect(rules.edition == .modern)
    }

    @Test
    func `edition can be set through the protocol`() {
        var content: any PublishedContent = Creature(name: "Froghemoth", source: "VGM")
        content.edition = .legacy
        #expect(content.edition == .legacy)
    }

    @Test
    func `edition that is set is encoded`() throws {
        let json = #"""
        {
            "name": "Blinded",
            "source": "PHB",
            "entries": [],
            "_edition": "classic"
        }
        """#
        try testCodable(
            json: json,
            value: Condition.Rules(name: "Blinded", source: "PHB", edition: .legacy, entries: []),
        )
    }
}
