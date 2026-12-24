//
//  StartingEquipment+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct StartingEquipmentCodableTests {
    @Test
    func `Equipment that is given`() throws {
        try testCodable(
            json: """
            {
                "_": [
                    "common clothes|phb",
                    {
                        "item": "pouch|phb",
                        "containsValue": 1500
                    }
                ]
            }
            """,
            value: StartingEquipment.all([
                .init(.item("common clothes|phb")),
                .init(.item("pouch|phb"), containedValue: 1500),
            ]),
        )
    }

    @Test
    func `Choice of equipment`() throws {
        try testCodable(
            json: """
            {
                "a": [
                    {
                        "item": "book|phb",
                        "displayName": "prayer book"
                    }
                ],
                "b": [
                    {
                        "special": "prayer wheel"
                    }
                ]
            }
            """,
            value: StartingEquipment.choice([
                "a": [.init(.item("book|phb"), displayName: "prayer book")],
                "b": [.init(.special("prayer wheel"))],
            ]),
        )
    }

    @Test
    func `Equipment both given and a choice throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(StartingEquipment.self, from: Data(#"{"_": [], "a": []}"#.utf8))
        }
    }
}

struct StartingEquipmentEquipmentCodableTests {
    @Test
    func `Item`() throws {
        try testCodable(
            json: """
            "dagger|xphb"
            """,
            value: StartingEquipment.Equipment(.item("dagger|xphb")),
        )
    }

    @Test
    func `Item without a source`() throws {
        try testCodable(
            json: """
            "dagger"
            """,
            value: StartingEquipment.Equipment(.item("dagger|phb")),
            encodedJson: """
            "dagger|phb"
            """,
        )
    }

    @Test
    func `Several of an item`() throws {
        try testCodable(
            json: """
            {
                "item": "parchment|xphb",
                "quantity": 10,
                "displayName": "Sheets"
            }
            """,
            value: StartingEquipment.Equipment(.item("parchment|xphb"), displayName: "Sheets", quantity: 10),
        )
    }

    @Test
    func `Item of a type`() throws {
        try testCodable(
            json: """
            {
                "equipmentType": "toolArtisan"
            }
            """,
            value: StartingEquipment.Equipment(.anyOf([.artisansTools])),
        )
    }

    @Test
    func `Item of several types`() throws {
        try testCodable(
            json: """
            {
                "equipmentTypes": [
                    "toolArtisan",
                    "instrumentMusical"
                ],
                "quantity": 2
            }
            """,
            value: StartingEquipment.Equipment(.anyOf([.artisansTools, .musicalInstrument]), quantity: 2),
        )
    }

    @Test
    func `Coins`() throws {
        try testCodable(
            json: """
            {
                "value": 5000
            }
            """,
            value: StartingEquipment.Equipment(.coins(5000)),
        )
    }

    @Test
    func `Special equipment`() throws {
        try testCodable(
            json: """
            {
                "special": "purse",
                "containsValue": 2000,
                "worthValue": 1000
            }
            """,
            value: StartingEquipment.Equipment(.special("purse"), containedValue: 2000, worth: 1000),
        )
    }
}
