//
//  Deity+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DeityCopyingTests {
    static let forgottenRealms = Deity(
        name: "Tyr",
        source: "PHB",
        page: 294,
        pantheon: .forgottenRealms,
        entries: ["Tyr is just."],
    )

    static let norse = Deity(name: "Tyr", source: "PHB", pantheon: .norse, entries: ["Tyr is brave."])

    @Test
    func `Copy takes what it leaves out and changes its entries`() throws {
        let json = #"""
        {
            "deity": [
                {
                    "name": "Tyr",
                    "source": "HB",
                    "_copy": {
                        "name": "Tyr",
                        "pantheon": "Forgotten Realms",
                        "source": "PHB",
                        "_mod": {
                            "entries": {"mode": "appendArr", "items": "He is also blind."}
                        }
                    }
                },
                {
                    "name": "Tyr",
                    "pantheon": "Forgotten Realms",
                    "source": "PHB",
                    "page": 294,
                    "entries": ["Tyr is just."]
                }
            ]
        }
        """#
        let deities = try JSONDecoder().decode(
            Deities.self,
            from: Data(json.utf8),
            configuration: Deities.emptyConfiguration(editions: [:]),
        )
        #expect(deities.deities == [
            Deity(
                name: "Tyr",
                source: "HB",
                copyOf: Self.forgottenRealms.identifier,
                pantheon: .forgottenRealms,
                entries: ["Tyr is just.", "He is also blind."],
            ),
            Self.forgottenRealms,
        ])
    }

    @Test(arguments: [Self.forgottenRealms, Self.norse])
    func `Copy finds its parent among deities that share a name`(parent: Deity) throws {
        let json = #"""
        {
            "deity": [
                {"name": "Tyr", "pantheon": "Norse", "source": "PHB", "entries": ["Tyr is brave."]},
                {"name": "Tyr", "pantheon": "Forgotten Realms", "source": "PHB", "entries": ["Tyr is just."]},
                {
                    "name": "Tyr",
                    "source": "HB",
                    "_copy": {"name": "Tyr", "pantheon": "\#(parent.pantheon.rawValue)", "source": "PHB"}
                }
            ]
        }
        """#
        let deities = try JSONDecoder().decode(
            Deities.self,
            from: Data(json.utf8),
            configuration: Deities.emptyConfiguration(editions: [:]),
        ).deities
        #expect(deities.last?.entries == parent.entries)
        #expect(deities.last?.pantheon == parent.pantheon)
        #expect(deities.last?.copyOf == parent.identifier)
    }

    @Test
    func `Copy of a deity in another file needs its parent`() throws {
        let json = #"""
        {
            "deity": [
                {"name": "Tyr", "source": "HB", "_copy": {"name": "Tyr", "pantheon": "Norse", "source": "PHB"}}
            ]
        }
        """#
        let data = Data(json.utf8)

        // The deity of another pantheon is not the parent.
        var configuration = Deities.emptyConfiguration(editions: [:])
        Deities([Self.forgottenRealms]).addParents(to: &configuration)
        #expect(throws: UnresolvedCopiesError([.deity: ["Tyr|PHB"]])) {
            try JSONDecoder().decode(Deities.self, from: data, configuration: configuration)
        }

        Deities([Self.norse]).addParents(to: &configuration)
        let deities = try JSONDecoder().decode(Deities.self, from: data, configuration: configuration).deities
        #expect(deities.map(\.entries) == [Self.norse.entries])
    }
}
