//
//  Psionic+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct PsionicCopyingTests {
    @Test
    func `Copy takes what it leaves out and changes its entries`() throws {
        let json = #"""
        {
            "psionic": [
                {
                    "name": "Blade Meld",
                    "source": "HB",
                    "_copy": {
                        "name": "Blade Talent",
                        "source": "UATheMysticClass",
                        "_mod": {
                            "entries": {"mode": "appendArr", "items": "It can't be dropped."}
                        }
                    }
                },
                {
                    "name": "Blade Talent",
                    "source": "UATheMysticClass",
                    "page": 28,
                    "type": "D",
                    "order": "Immortal",
                    "focus": "You feel at one with a blade.",
                    "modes": [{"name": "Cut", "entries": ["It hurts."]}],
                    "entries": ["The blade is part of you."]
                }
            ]
        }
        """#
        let psionics = try JSONDecoder().decode(
            Psionics.self,
            from: Data(json.utf8),
            configuration: Psionics.emptyConfiguration(editions: [:]),
        ).psionics
        #expect(psionics == [
            Psionic(
                name: "Blade Meld",
                source: "HB",
                copyOf: "Blade Talent|UATheMysticClass",
                type: .discipline,
                order: .immortal,
                entries: ["The blade is part of you.", "It can't be dropped."],
                focus: "You feel at one with a blade.",
                modes: [.init(name: "Cut", entries: ["It hurts."])],
            ),
            Psionic(
                name: "Blade Talent",
                source: "UATheMysticClass",
                page: 28,
                type: .discipline,
                order: .immortal,
                entries: ["The blade is part of you."],
                focus: "You feel at one with a blade.",
                modes: [.init(name: "Cut", entries: ["It hurts."])],
            ),
        ])
    }

    @Test
    func `Copy of a psionic in another file needs its parent`() throws {
        let json = #"""
        {
            "psionic": [
                {"name": "Glow", "source": "HB", "_copy": {"name": "Light Step", "source": "UATheMysticClass"}}
            ]
        }
        """#
        let data = Data(json.utf8)
        #expect(throws: UnresolvedCopiesError([.psionic: ["Light Step|UATheMysticClass"]])) {
            try JSONDecoder().decode(
                Psionics.self,
                from: data,
                configuration: Psionics.emptyConfiguration(editions: [:]),
            )
        }

        let parent = Psionic(name: "Light Step", source: "UATheMysticClass", type: .talent)
        var configuration = Psionics.emptyConfiguration(editions: [:])
        Psionics(psionics: [parent]).addParents(to: &configuration)
        let psionics = try JSONDecoder().decode(Psionics.self, from: data, configuration: configuration).psionics
        #expect(psionics.map(\.type) == [parent.type])
        #expect(psionics.map(\.copyOf) == [parent.uid])
    }
}
