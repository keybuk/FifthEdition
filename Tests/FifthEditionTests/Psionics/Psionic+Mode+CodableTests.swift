//
//  Psionic+Mode+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct PsionicModeCodableTests {
    @Test
    func `Mode with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Bestial Transformation",
                "entries": [
                    "You alter your form."
                ]
            }
            """,
            value: Psionic.Mode(name: "Bestial Transformation", entries: ["You alter your form."]),
        )
    }

    @Test
    func `Mode with a cost and concentration`() throws {
        try testCodable(
            json: """
            {
                "cost": {
                    "min": 7,
                    "max": 7
                },
                "concentration": {
                    "duration": 1,
                    "unit": "hr"
                },
                "name": "Energy Immunity",
                "entries": [
                    "You can grant immunity to fire."
                ]
            }
            """,
            value: Psionic.Mode(
                name: "Energy Immunity",
                cost: 7...7,
                concentration: .init(1, .hour),
                entries: ["You can grant immunity to fire."],
            ),
        )
    }

    @Test
    func `Mode with a range of costs`() throws {
        try testCodable(
            json: """
            {
                "cost": {
                    "min": 1,
                    "max": 7
                },
                "name": "Psychic Assault",
                "entries": []
            }
            """,
            value: Psionic.Mode(name: "Psychic Assault", cost: 1...7),
        )
    }

    @Test
    func `Mode with submodes`() throws {
        try testCodable(
            json: """
            {
                "name": "Bestial Transformation",
                "entries": [],
                "submodes": [
                    {
                        "cost": {
                            "min": 2,
                            "max": 2
                        },
                        "name": "Amphibious",
                        "entries": [
                            "You gain gills."
                        ]
                    }
                ]
            }
            """,
            value: Psionic.Mode(
                name: "Bestial Transformation",
                submodes: [Psionic.Mode(name: "Amphibious", cost: 2...2, entries: ["You gain gills."])],
            ),
        )
    }

    @Test
    func `Cost that ends before it starts throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                Psionic.Mode.self,
                from: Data(#"{"name": "Psychic Assault", "cost": {"min": 7, "max": 1}, "entries": []}"#.utf8),
            )
        }
    }
}
