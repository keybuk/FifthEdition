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
        let feats = try JSONDecoder().decode(
            Feats.self,
            from: Data(json.utf8),
            configuration: Feats.emptyConfiguration(editions: [:]),
        )
        let repeatable = Feat.Repeatable(note: "Choose another time.")
        #expect(feats.feats == [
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
        let feats = try JSONDecoder().decode(
            Feats.self,
            from: Data(json.utf8),
            configuration: Feats.emptyConfiguration(editions: [:]),
        )
        #expect(feats.feats.map(\.repeatable) == [nil, Feat.Repeatable(note: "Again.")])
    }
}

struct FeatVersionsTests {
    @Test
    func `Version follows its feat and replaces an entry`() throws {
        let json = #"""
        {
            "feat": [{
                "name": "Strike of the Giants",
                "source": "BGG",
                "page": 11,
                "otherSources": [{"source": "HB"}],
                "entries": [
                    "Choose a strike:",
                    {"type": "entries", "name": "Cloud Strike", "entries": ["The target can't see you."]},
                    {"type": "entries", "name": "Fire Strike", "entries": ["The target burns."]}
                ],
                "_versions": [{
                    "name": "Strike of the Giants; Cloud",
                    "source": "BGG",
                    "_mod": {
                        "entries": [
                            {"mode": "replaceArr", "replace": {"index": 0}, "items": ["You have this strike:"]},
                            {"mode": "removeArr", "names": ["Fire Strike"]}
                        ]
                    }
                }]
            }]
        }
        """#
        let feats = try JSONDecoder().decode(
            Feats.self,
            from: Data(json.utf8),
            configuration: Feats.emptyConfiguration(editions: [:]),
        ).feats
        #expect(feats.map(\.name) == ["Strike of the Giants", "Strike of the Giants; Cloud"])
        #expect(feats[0].versions == [feats[1].uid])
        #expect(feats[1] == Feat(
            name: "Strike of the Giants; Cloud",
            source: "BGG",
            page: 11,
            otherSources: ["HB"],
            versionOf: feats[0].uid,
            entries: [
                "You have this strike:",
                .entries(.init(name: "Cloud Strike", entries: ["The target can't see you."])),
            ],
        ))
    }

    @Test
    func `Version isn't also from its own source`() throws {
        let json = #"""
        {
            "feat": [{
                "name": "Alert",
                "source": "PHB",
                "otherSources": [{"source": "HB"}],
                "additionalSources": [{"source": "HB"}, {"source": "XGE"}],
                "referenceSources": ["HB"],
                "entries": [],
                "_versions": [{"name": "Alert; Awake", "source": "HB"}]
            }]
        }
        """#
        let feats = try JSONDecoder().decode(
            Feats.self,
            from: Data(json.utf8),
            configuration: Feats.emptyConfiguration(editions: [:]),
        ).feats
        #expect(feats[1].otherSources == [])
        #expect(feats[1].additionalSources == ["XGE"])
        #expect(feats[1].referenceSources == [])
    }
}
