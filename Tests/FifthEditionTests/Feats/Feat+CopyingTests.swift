//
//  Feat+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct FeatCopyingTests {
    @Test
    func `Copy takes what it leaves out and changes its entries`() throws {
        let json = #"""
        {
            "feat": [
                {
                    "name": "Vigilant",
                    "source": "HB",
                    "_copy": {
                        "name": "Alert",
                        "source": "XPHB",
                        "_mod": {
                            "entries": {"mode": "appendArr", "items": "You sleep with one eye open."}
                        }
                    }
                },
                {
                    "name": "Alert",
                    "source": "XPHB",
                    "page": 200,
                    "category": "O",
                    "repeatable": true,
                    "repeatableNote": "Choose another time.",
                    "entries": ["You gain the following benefits."]
                }
            ]
        }
        """#
        let feats = try JSONDecoder().decode(Feats.self, from: Data(json.utf8))
        let repeatable = Feat.Repeatable(note: "Choose another time.")
        #expect(feats.feat == [
            Feat(
                name: "Vigilant",
                source: "HB",
                copyOf: "Alert|XPHB",
                category: .origin,
                repeatable: repeatable,
                entries: ["You gain the following benefits.", "You sleep with one eye open."],
            ),
            Feat(
                name: "Alert",
                source: "XPHB",
                page: 200,
                category: .origin,
                repeatable: repeatable,
                entries: ["You gain the following benefits."],
            ),
        ])
    }

    @Test
    func `Copy that says it isn't repeatable`() throws {
        let json = #"""
        {
            "feat": [
                {"name": "Once", "source": "HB", "repeatable": false, "_copy": {"name": "Often", "source": "HB"}},
                {"name": "Often", "source": "HB", "repeatable": true, "repeatableNote": "Again.", "entries": []}
            ]
        }
        """#
        let feats = try JSONDecoder().decode(Feats.self, from: Data(json.utf8))
        #expect(feats.feat.map(\.repeatable) == [nil, Feat.Repeatable(note: "Again.")])
    }
}
