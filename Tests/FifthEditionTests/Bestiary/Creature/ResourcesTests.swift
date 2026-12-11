//
//  ResourcesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 8/22/26.
//

@testable import FifthEdition
import Foundation
import Testing

struct CreatureResourcesCodableTests {
    @Test
    func `Resources encodes formula in object with average`() throws {
        try testCodable(
            json: """
            [
                {
                    "name": "Souls",
                    "value": 24,
                    "formula": "4d6 + 10"
                }
            ]
            """,
            value: Creature.Resources([
                "Souls": .resource(.init(.d6, count: 4, modifier: 10)),
            ]),
        )
    }

    @Test
    func `Resources encodes formula in object with given value`() throws {
        try testCodable(
            json: """
            [
                {
                    "name": "Souls",
                    "value": 30,
                    "formula": "4d6 + 10"
                }
            ]
            """,
            value: Creature.Resources([
                "Souls": .resource(.init(.d6, count: 4, modifier: 10), value: 30),
            ]),
        )
    }

    @Test
    func `Resources encodes value in object`() throws {
        try testCodable(
            json: """
            [
                {
                    "name": "Mana",
                    "value": 8
                }
            ]
            """,
            value: Creature.Resources([
                "Mana": .value(8),
            ]),
        )
    }

    @Test
    func `Resources encodes value with unparseable formula in object`() throws {
        try testCodable(
            json: """
            [
                {
                    "name": "Extra Life",
                    "value": 2,
                    "formula": "coin toss"
                }
            ]
            """,
            value: Creature.Resources([
                "Extra Life": .value(2, formula: "coin toss"),
            ]),
        )
    }
}

struct CreatureResourcesCollectionTests {
    @Test
    func `subscript(_:)`() {
        let resources = Creature.Resources([
            "Souls": "4d6 + 10",
            "Mana": 8,
        ])
        #expect(resources["Souls"] == "4d6 + 10")
        #expect(resources["Mana"] == 8)
    }

    @Test
    func `isEmpty returns true for empty resources`() {
        let resources = Creature.Resources([:])
        #expect(resources.isEmpty == true)
    }

    @Test
    func `isEmpty returns false if resources`() {
        let resources = Creature.Resources([
            "Souls": "4d6 + 10",
            "Mana": 8,
        ])
        #expect(resources.isEmpty == false)
    }
}

struct CreatureResourcesInitTests {
    @Test
    func `init(_:) sets resourcex`() {
        let resources = Creature.Resources([
            "Souls": "4d6 + 10",
            "Mana": 8,
        ])
        #expect(resources.resources == [
            "Souls": "4d6 + 10",
            "Mana": 8,
        ])
    }

    @Test
    func `init(dictionaryLiteral:) sets resources`() {
        let resources: Creature.Resources = [
            "Souls": "4d6 + 10",
            "Mana": 8,
        ]
        #expect(resources.resources == [
            "Souls": "4d6 + 10",
            "Mana": 8,
        ])
    }
}
