//
//  Object+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation
import Testing
@testable import FifthEdition

struct ObjectCopyingTests {
    @Test
    func `Copy takes what it leaves out and changes its entries`() throws {
        let json = #"""
        {
            "object": [
                {
                    "name": "Keg",
                    "source": "HB",
                    "str": 12,
                    "_copy": {
                        "name": "Barrel",
                        "source": "HF",
                        "_mod": {
                            "entries": {"mode": "replaceTxt", "replace": "barrel", "with": "keg"},
                            "actionEntries": {"mode": "appendArr", "items": "It rolls away."}
                        },
                        "_preserve": {"tokenCredit": true}
                    }
                },
                {
                    "name": "Barrel",
                    "source": "HF",
                    "page": 10,
                    "size": ["M"],
                    "objectType": "GEN",
                    "str": 10,
                    "dex": 1,
                    "hp": 18,
                    "entries": ["This barrel isn't a mimic."],
                    "tokenCredit": "A Cooper",
                    "hasToken": true
                }
            ]
        }
        """#
        let objects = try JSONDecoder().decode(
            Objects.self,
            from: Data(json.utf8),
            configuration: Objects.emptyConfiguration(editions: [:]),
        ).objects
        #expect(objects == [
            Object(
                name: "Keg",
                source: "HB",
                copyOf: "Barrel|HF",
                type: .generic,
                size: [.medium],
                hitPoints: .fixed(18),
                abilities: [.strength: 12, .dexterity: 1],
                entries: ["This keg isn't a mimic."],
                actionEntries: ["It rolls away."],
                tokenCredit: "A Cooper",
            ),
            Object(
                name: "Barrel",
                source: "HF",
                page: 10,
                type: .generic,
                size: [.medium],
                hitPoints: .fixed(18),
                abilities: [.strength: 10, .dexterity: 1],
                entries: ["This barrel isn't a mimic."],
                hasToken: true,
                tokenCredit: "A Cooper",
            ),
        ])
    }

    @Test
    func `Copy of an object in another file needs its parent`() throws {
        let json = #"{"object": [{"name": "Keg", "source": "HB", "_copy": {"name": "Barrel", "source": "HF"}}]}"#
        let data = Data(json.utf8)
        #expect(throws: UnresolvedCopiesError([.object: ["Barrel|HF"]])) {
            try JSONDecoder().decode(Objects.self, from: data, configuration: Objects.emptyConfiguration(editions: [:]))
        }

        let parent = Object(name: "Barrel", source: "HF", type: .generic, size: [.medium])
        var configuration = Objects.emptyConfiguration(editions: [:])
        Objects([parent]).addParents(to: &configuration)
        let objects = try JSONDecoder().decode(Objects.self, from: data, configuration: configuration).objects
        #expect(objects.map(\.type) == [.generic])
        #expect(objects.map(\.copyOf) == [parent.uid])
    }

    @Test
    func `Copy that changes anything else throws`() {
        let json = #"""
        {
            "object": [
                {
                    "name": "Keg",
                    "source": "HB",
                    "_copy": {
                        "name": "Barrel",
                        "source": "HB",
                        "_mod": {"objectType": {"mode": "appendArr", "items": "GEN"}}
                    }
                },
                {"name": "Barrel", "source": "HB", "objectType": "GEN"}
            ]
        }
        """#
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                Objects.self,
                from: Data(json.utf8),
                configuration: Objects.emptyConfiguration(editions: [:]),
            )
        }
    }
}
