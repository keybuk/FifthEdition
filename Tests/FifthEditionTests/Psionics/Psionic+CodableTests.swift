//
//  Psionic+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Testing
@testable import FifthEdition

struct PsionicCodableTests {
    @Test
    func `Psionic with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Beacon",
                "source": "UATheMysticClass",
                "type": "T"
            }
            """,
            value: Psionic(name: "Beacon", source: "UATheMysticClass", type: .talent),
        )
    }

    @Test
    func `Psionic that is a copy`() throws {
        try testCodable(
            json: """
            {
                "name": "Lighthouse",
                "source": "HB",
                "type": "T",
                "_copyOf": {
                    "name": "Beacon",
                    "source": "UATheMysticClass"
                }
            }
            """,
            value: Psionic(name: "Lighthouse", source: "HB", copyOf: "Beacon|UATheMysticClass", type: .talent),
        )
    }

    @Test
    func `Psionic with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Adaptive Body",
                "source": "UATheMysticClass",
                "page": 10,
                "type": "D",
                "focus": "You don't need to eat, breathe, or sleep.",
                "order": "Immortal",
                "modes": [
                    {
                        "name": "Energy Immunity",
                        "entries": [
                            "You can grant immunity to fire."
                        ]
                    }
                ],
                "entries": [
                    "You can alter your body."
                ]
            }
            """,
            value: Psionic(
                name: "Adaptive Body",
                source: "UATheMysticClass",
                page: 10,
                type: .discipline,
                order: .immortal,
                entries: ["You can alter your body."],
                focus: "You don't need to eat, breathe, or sleep.",
                modes: [Psionic.Mode(name: "Energy Immunity", entries: ["You can grant immunity to fire."])],
            ),
        )
    }

    @Test
    func `Psionic with a type and order used by homebrew`() throws {
        try testCodable(
            json: """
            {
                "name": "Web Slinging",
                "source": "HB",
                "type": "SpideySense",
                "order": "2nd-Order"
            }
            """,
            value: Psionic(
                name: "Web Slinging",
                source: "HB",
                type: .init(rawValue: "SpideySense"),
                order: .init(rawValue: "2nd-Order"),
            ),
        )
    }
}
