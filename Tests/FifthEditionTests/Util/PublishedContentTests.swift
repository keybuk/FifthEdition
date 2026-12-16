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
    func `inferredEdition is legacy when reprinted`() {
        let rules = Condition.Rules(name: "Blinded", source: "PHB", reprintedAs: ["Blinded|XPHB"], entries: [])
        #expect(rules.inferredEdition == .legacy)
    }

    @Test
    func `inferredEdition is modern when not reprinted`() {
        let rules = Condition.Rules(name: "Blinded", source: "XPHB", entries: [])
        #expect(rules.inferredEdition == .modern)
    }
}
