//
//  Deity+IdentifierTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DeityIdentifierTests {
    @Test
    func `Identifier decodes from an object holding name, pantheon, and source`() throws {
        let json = #"{"name": "Tyr", "pantheon": "Norse", "source": "PHB"}"#
        let identifier = try JSONDecoder().decode(Deity.Identifier.self, from: Data(json.utf8))
        #expect(identifier == Deity.Identifier("Tyr", pantheon: .norse, source: "PHB"))
    }

    @Test(arguments: [
        ("Tyr|Norse|PHB", Deity.Identifier("Tyr", pantheon: .norse, source: "PHB")),
        ("Tyr|Norse", Deity.Identifier("Tyr", pantheon: .norse, source: "PHB")),
        ("Tyr||SCAG", Deity.Identifier("Tyr", pantheon: .forgottenRealms, source: "SCAG")),
        ("Tyr", Deity.Identifier("Tyr", pantheon: .forgottenRealms, source: "PHB")),
    ])
    func `init(string:) parses identifier`(string: String, expected: Deity.Identifier) {
        #expect(Deity.Identifier(string: string) == expected)
    }

    @Test(arguments: ["", "|Norse|PHB", "Tyr|Norse|PHB|Tyr"])
    func `init(string:) returns nil when it isn't valid`(string: String) {
        #expect(Deity.Identifier(string: string) == nil)
    }

    @Test
    func `string returns identifier`() {
        #expect(Deity.Identifier("Tyr", pantheon: .norse, source: "PHB").string == "Tyr|Norse|PHB")
    }

    @Test
    func `uid returns name and source`() {
        #expect(Deity.Identifier("Tyr", pantheon: .norse, source: "PHB").uid == UID("Tyr", source: "PHB"))
    }

    @Test
    func `Identifier from string literal`() {
        #expect("Tyr|Norse|PHB" as Deity.Identifier == Deity.Identifier("Tyr", pantheon: .norse, source: "PHB"))
    }

    @Test
    func `Case is not significant`() {
        let identifiers: Set<Deity.Identifier> = ["Tyr|Norse|PHB", "tyr|norse|phb"]
        #expect(identifiers.count == 1)
    }

    @Test
    func `Deities that share a name have identifiers of their own`() {
        let norse = Deity(name: "Tyr", source: "PHB", pantheon: .norse)
        let forgottenRealms = Deity(name: "Tyr", source: "PHB", pantheon: .forgottenRealms)
        #expect(norse.uid == forgottenRealms.uid)
        #expect(norse.identifier != forgottenRealms.identifier)
    }
}
