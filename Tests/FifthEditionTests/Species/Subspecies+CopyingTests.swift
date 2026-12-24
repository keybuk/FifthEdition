//
//  Subspecies+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SubspeciesCopyingTests {
    @Test
    func `Copy takes the species of its parent`() throws {
        let json = #"""
        {
            "subrace": [
                {
                    "source": "PHB",
                    "raceName": "Human",
                    "raceSource": "PHB"
                },
                {
                    "name": "Variant",
                    "source": "PHB",
                    "raceName": "Human",
                    "raceSource": "PHB",
                    "entries": [
                        {
                            "type": "entries",
                            "name": "Feat",
                            "entries": ["You gain a feat."],
                            "data": {"overwrite": "Age"}
                        }
                    ]
                },
                {
                    "name": "Amonkhet",
                    "source": "PSA",
                    "_copy": {
                        "name": "Variant",
                        "source": "PHB",
                        "raceName": "Human",
                        "raceSource": "PHB"
                    }
                }
            ]
        }
        """#
        let taxonomy = try JSONDecoder().decode(Taxonomy.self, from: Data(json.utf8))
        #expect(taxonomy.subspecies.last == Subspecies(
            name: "Amonkhet",
            species: "Human|PHB",
            source: "PSA",
            copyOf: "Variant|PHB",
            entries: [.entries(.init(name: "Feat", entries: ["You gain a feat."]))],
            replacedTraits: ["Feat": "Age"],
        ))
    }
}
