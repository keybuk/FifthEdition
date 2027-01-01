//
//  Background+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct BackgroundCopyingTests {
    @Test
    func `Copy takes what it leaves out and changes its entries`() throws {
        let json = #"""
        {
            "background": [
                {
                    "name": "Mercenary",
                    "source": "HB",
                    "_copy": {
                        "name": "Soldier",
                        "source": "PHB",
                        "_mod": {
                            "entries": {"mode": "appendArr", "items": "You fought for coin."}
                        }
                    }
                },
                {
                    "name": "Soldier",
                    "source": "PHB",
                    "page": 140,
                    "skillProficiencies": [{"athletics": true}],
                    "entries": ["War has been your life."]
                }
            ]
        }
        """#
        let backgrounds = try JSONDecoder().decode(
            Backgrounds.self,
            from: Data(json.utf8),
            configuration: Backgrounds.emptyConfiguration(editions: [:]),
        )
        #expect(backgrounds.backgrounds == [
            Background(
                name: "Mercenary",
                source: "HB",
                copyOf: "Soldier|PHB",
                entries: ["War has been your life.", "You fought for coin."],
                skillProficiencies: [Proficiencies([.athletics])],
            ),
            Background(
                name: "Soldier",
                source: "PHB",
                page: 140,
                entries: ["War has been your life."],
                skillProficiencies: [Proficiencies([.athletics])],
            ),
        ])
    }

    @Test
    func `Copy of a background in another file needs its parent`() throws {
        let json = #"{"background": [{"name": "Spy", "source": "HB", "_copy": {"name": "Criminal", "source": "PHB"}}]}"#
        let data = Data(json.utf8)
        #expect(throws: UnresolvedCopiesError.self) {
            try JSONDecoder().decode(
                Backgrounds.self,
                from: data,
                configuration: Backgrounds.emptyConfiguration(editions: [:]),
            )
        }

        let parent = Background(name: "Criminal", source: "PHB", entries: ["You broke the law."])
        let backgrounds = try JSONDecoder().decode(
            Backgrounds.self,
            from: data,
            configuration: Backgrounds.DecodingConfiguration(
                backgrounds: CopyDecodingConfiguration([parent.uid: parent], editions: [:]),
            ),
        )
        #expect(backgrounds.backgrounds.first?.entries == parent.entries)
        #expect(backgrounds.backgrounds.first?.copyOf == parent.uid)
    }
}
