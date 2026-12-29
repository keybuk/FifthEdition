//
//  Recipe+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct RecipeCodableTests {
    @Test
    func `Recipe with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Iron Rations",
                "source": "HF",
                "ingredients": [
                    "Hardtack"
                ],
                "instructions": [
                    "Chew."
                ]
            }
            """,
            value: Recipe(
                name: "Iron Rations",
                source: "HF",
                ingredients: ["Hardtack"],
                instructions: ["Chew."],
            ),
        )
    }

    @Test
    func `Recipe that is a copy`() throws {
        try testCodable(
            json: """
            {
                "name": "Steel Rations",
                "source": "HB",
                "ingredients": [
                    "Hardtack"
                ],
                "instructions": [
                    "Chew harder."
                ],
                "_copyOf": {
                    "name": "Iron Rations",
                    "source": "HF"
                }
            }
            """,
            value: Recipe(
                name: "Steel Rations",
                source: "HB",
                copyOf: "Iron Rations|HF",
                ingredients: ["Hardtack"],
                instructions: ["Chew harder."],
            ),
        )
    }

    @Test
    func `Recipe with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Owlbear Milk",
                "alias": [
                    "The Hooting Growl"
                ],
                "source": "HF",
                "otherSources": [
                    {
                        "source": "HFDoMM"
                    }
                ],
                "referenceSources": [
                    "PaF"
                ],
                "page": 200,
                "time": {
                    "total": 30,
                    "cooking": {
                        "min": 10,
                        "max": 15
                    },
                    "fermentation": 1440
                },
                "serves": {
                    "min": 4,
                    "max": 6,
                    "note": "as a snack"
                },
                "makes": "about 2 quarts",
                "ingredients": [
                    {
                        "type": "ingredient",
                        "entry": "{=amount1/v} cups milk",
                        "amount1": 2
                    }
                ],
                "equipment": [
                    "Owlbear"
                ],
                "instructions": [
                    "Milk the owlbear."
                ],
                "noteCook": [
                    "Wear armor."
                ],
                "type": "Elixir/Ale",
                "diet": "C",
                "miscTags": [
                    "alcohol"
                ],
                "allergenGroups": [
                    "milk"
                ],
                "dishTypes": [
                    "drink"
                ],
                "hasFluff": true,
                "hasFluffImages": true
            }
            """,
            value: Recipe(
                name: "Owlbear Milk",
                alias: ["The Hooting Growl"],
                source: "HF",
                page: 200,
                otherSources: [Citation("HFDoMM")],
                referenceSources: ["PaF"],
                type: "Elixir/Ale",
                makes: "about 2 quarts",
                serves: .init(4...6, note: "as a snack"),
                time: [.total: 30...30, .cooking: 10...15, .init(rawValue: "fermentation"): 1440...1440],
                ingredients: [.ingredient(.init(entry: "{=amount1/v} cups milk", amounts: [1: 2]))],
                equipment: ["Owlbear"],
                cooksNotes: ["Wear armor."],
                instructions: ["Milk the owlbear."],
                allergenGroups: [.milk],
                diet: .vegetarian,
                dishTypes: [.drink],
                miscTags: [.alcohol],
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }

    @Test
    func `Recipe that makes a number`() throws {
        try testCodable(
            json: """
            {
                "name": "Goodberry",
                "source": "HB",
                "makes": 10,
                "ingredients": [],
                "instructions": [],
                "dishTypes": [
                    "SpideySnack"
                ]
            }
            """,
            value: Recipe(
                name: "Goodberry",
                source: "HB",
                makes: 10,
                ingredients: [],
                instructions: [],
                dishTypes: [.init(rawValue: "SpideySnack")],
            ),
        )
    }

    @Test
    func `Time that is out of order`() {
        let json = """
        {
            "name": "Goodberry",
            "source": "HB",
            "time": {"total": {"min": 2, "max": 1}},
            "ingredients": [],
            "instructions": []
        }
        """
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Recipe.self, from: Data(json.utf8))
        }
    }
}
