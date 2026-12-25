//
//  Vehicle+Ship+Component+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct VehicleShipComponentCodableTests {
    @Test
    func `Component with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Naval Ram"
            }
            """,
            value: Vehicle.Ship.Component(name: "Naval Ram"),
        )
    }

    @Test
    func `Component with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Oars",
                "isControl": true,
                "ac": 12,
                "hp": 100,
                "hpNote": "-5 ft. speed per 25 damage taken",
                "dt": 5,
                "count": 2,
                "locomotion": [
                    {
                        "mode": "water",
                        "entries": [
                            "Rowing."
                        ]
                    }
                ],
                "speed": [
                    {
                        "mode": "water",
                        "entries": [
                            "20 ft."
                        ]
                    }
                ],
                "entries": [
                    "Row."
                ]
            }
            """,
            value: Vehicle.Ship.Component(
                name: "Oars",
                count: 2,
                armorClass: 12,
                hitPoints: .init(100, note: "-5 ft. speed per 25 damage taken", damageThreshold: 5),
                isControl: true,
                locomotion: [.init(mode: "water", entries: ["Rowing."])],
                speeds: [.init(mode: "water", entries: ["20 ft."])],
                entries: ["Row."],
            ),
        )
    }
}
