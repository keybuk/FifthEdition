//
//  Species+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpeciesCopyingTests {
    @Test
    func `Copy takes what it leaves out and removes what it says to`() throws {
        let json = #"""
        {
            "race": [
                {
                    "name": "Boggart",
                    "source": "LFL",
                    "lineage": null,
                    "darkvision": 120,
                    "_copy": {
                        "name": "Goblin",
                        "source": "MPMM",
                        "_mod": {
                            "entries": {"mode": "appendArr", "items": "You are a boggart."}
                        }
                    }
                },
                {
                    "name": "Goblin",
                    "source": "MPMM",
                    "page": 19,
                    "size": ["S"],
                    "speed": 30,
                    "darkvision": 60,
                    "blindsight": 10,
                    "lineage": "VRGR",
                    "entries": ["You are small."]
                }
            ]
        }
        """#
        let taxonomy = try JSONDecoder().decode(Taxonomy.self, from: Data(json.utf8))
        #expect(taxonomy.species.first == Species(
            name: "Boggart",
            source: "LFL",
            copyOf: "Goblin|MPMM",
            sizes: [.small],
            speeds: 30,
            senses: [.darkvision: 120, .blindsight: 10],
            entries: ["You are small.", "You are a boggart."],
        ))
    }
}
