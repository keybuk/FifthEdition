//
//  Vehicle+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation
import Testing
@testable import FifthEdition

struct VehicleCopyingTests {
    /// Decodes an array of vehicles.
    /// - Parameter json: JSON of the array.
    /// - Returns: The vehicles.
    /// - Throws: ``UnresolvedCopiesError`` when a parent is missing, and `DecodingError` when the data is not valid.
    static func vehicles(_ json: String) throws -> [Vehicle] {
        try JSONDecoder().decode(
            Vehicles.self,
            from: Data(#"{"vehicle": \#(json)}"#.utf8),
            configuration: Vehicles.emptyConfiguration(editions: [:]),
        ).vehicles
    }

    @Test
    func `Copy of a ship takes what it leaves out and changes its components`() throws {
        let vehicles = try Self.vehicles(#"""
        [
            {
                "name": "Cod",
                "source": "HB",
                "vehicleType": "SHIP",
                "capCrew": 4,
                "_copy": {
                    "name": "Keelboat",
                    "source": "HF",
                    "_mod": {
                        "action": [
                            {
                                "mode": "replaceTxt",
                                "replace": "the keelboat",
                                "with": "Cod",
                                "flags": "i",
                                "props": [null, "items"]
                            }
                        ],
                        "control": {"mode": "replaceTxt", "replace": "keelboat", "with": "ship"},
                        "movement": [
                            {"mode": "replaceTxt", "replace": "25", "with": "20", "props": ["hpNote"]},
                            {"mode": "replaceTxt", "replace": "ft\\.$", "with": "feet", "props": ["speed"]}
                        ]
                    }
                }
            },
            {
                "name": "Keelboat",
                "source": "HF",
                "page": 188,
                "vehicleType": "SHIP",
                "size": "G",
                "capCrew": 3,
                "capPassenger": 1000,
                "str": 16,
                "action": [
                    "The keelboat can take 2 actions.",
                    {"type": "list", "items": ["Move the keelboat."]}
                ],
                "control": [{"name": "Helm", "ac": 12, "entries": ["Steers the keelboat."]}],
                "movement": [
                    {
                        "name": "Oars",
                        "hp": 100,
                        "hpNote": "-5 ft. per 25 damage",
                        "speed": [{"mode": "water", "entries": ["20 ft."]}]
                    }
                ],
                "hasToken": true
            }
        ]
        """#)
        #expect(vehicles.first == .ship(.init(
            name: "Cod",
            source: "HB",
            copyOf: "Keelboat|HF",
            size: .gargantuan,
            capacity: .init(crew: 4, passengers: 1000),
            abilities: [.strength: 16],
            actions: ["Cod can take 2 actions.", .list(.init(items: ["Move Cod."]))],
            controls: [.init(name: "Helm", armorClass: 12, entries: ["Steers the ship."])],
            movements: [
                .init(
                    name: "Oars",
                    hitPoints: .init(100, note: "-5 ft. per 20 damage"),
                    speeds: [.init(mode: "water", entries: ["20 feet"])],
                ),
            ],
        )))
    }

    @Test
    func `Copy is the type of vehicle that its parent is`() throws {
        let vehicles = try Self.vehicles(#"""
        [
            {"name": "Nautilus", "source": "HB", "_copy": {"name": "Nautiloid", "source": "HB"}},
            {"name": "Nautiloid", "source": "HB", "vehicleType": "SPELLJAMMER", "capCrew": 20},
            {
                "name": "Skiff",
                "source": "HB",
                "_copy": {
                    "name": "Skyskiff",
                    "source": "HB",
                    "_mod": {"station": {"mode": "removeArr", "names": "Helm"}}
                }
            },
            {
                "name": "Skyskiff",
                "source": "HB",
                "vehicleType": "ELEMENTAL_AIRSHIP",
                "capCrew": 2,
                "station": [{"name": "Helm"}, {"name": "Galley"}]
            },
            {
                "name": "Grinder",
                "source": "HB",
                "_copy": {
                    "name": "Demon Grinder",
                    "source": "HB",
                    "_mod": {
                        "reaction": {"mode": "appendArr", "items": {"name": "Grind", "entries": ["It grinds."]}}
                    }
                }
            },
            {"name": "Demon Grinder", "source": "HB", "vehicleType": "INFWAR", "speed": 1000}
        ]
        """#)
        #expect(vehicles.filter { $0.copyOf != nil } == [
            .spelljammer(.init(
                name: "Nautilus",
                source: "HB",
                copyOf: "Nautiloid|HB",
                capacity: .init(crew: 20),
            )),
            .elementalAirship(.init(
                name: "Skiff",
                source: "HB",
                copyOf: "Skyskiff|HB",
                capacity: .init(crew: 2),
                stations: [.init(name: "Galley")],
            )),
            .infernalWarMachine(.init(
                name: "Grinder",
                source: "HB",
                copyOf: "Demon Grinder|HB",
                speed: 1000,
                reactions: [.init("Grind", entries: ["It grinds."])],
            )),
        ])
    }

    @Test
    func `Copies of a creature and an object take what those leave out`() throws {
        let vehicles = try Self.vehicles(#"""
        [
            {
                "name": "Stahlmeister",
                "source": "HB",
                "_copy": {"name": "Stahlmaster", "source": "HB"}
            },
            {
                "name": "Stahlmaster",
                "source": "HB",
                "vehicleType": "CREATURE",
                "terrain": ["land"],
                "type": "construct",
                "str": 20
            },
            {
                "name": "Crab",
                "source": "HB",
                "capPassenger": 2,
                "_copy": {"name": "Apparatus", "source": "HB"}
            },
            {
                "name": "Apparatus",
                "source": "HB",
                "vehicleType": "OBJECT",
                "terrain": ["sea"],
                "objectType": "GEN",
                "hp": 200,
                "capCrew": 1
            }
        ]
        """#)
        guard case let .creature(creature, terrains) = try #require(vehicles.first) else {
            Issue.record("The copy of a creature is not a creature")
            return
        }
        #expect(creature.copyOf == "Stahlmaster|HB")
        #expect(creature.abilities == [.strength: 20])
        #expect(terrains == [.land])
        #expect(vehicles[2] == .object(
            Object(
                name: "Crab",
                source: "HB",
                copyOf: "Apparatus|HB",
                type: .generic,
                hitPoints: .fixed(200),
            ),
            terrains: [.sea],
            capacity: .init(crew: 1, passengers: 2),
        ))
    }

    @Test
    func `Copy of another type than its parent throws`() {
        #expect(throws: DecodingError.self) {
            try Self.vehicles(#"""
            [
                {
                    "name": "Nautilus",
                    "source": "HB",
                    "vehicleType": "SHIP",
                    "_copy": {"name": "Nautiloid", "source": "HB"}
                },
                {"name": "Nautiloid", "source": "HB", "vehicleType": "SPELLJAMMER"}
            ]
            """#)
        }
    }

    @Test
    func `Copy of a vehicle in another file needs its parent`() {
        #expect(throws: UnresolvedCopiesError([.vehicle: ["Keelboat|GoS"]])) {
            try Self.vehicles(#"[{"name": "Cod", "source": "HB", "_copy": {"name": "Keelboat", "source": "GoS"}}]"#)
        }
    }

    @Test
    func `Vehicle keeps what it is a copy of`() throws {
        try testCodable(
            json: """
            {
                "name": "Cod",
                "source": "HB",
                "vehicleType": "SHIP",
                "_copyOf": {
                    "name": "Keelboat",
                    "source": "GoS"
                }
            }
            """,
            value: Vehicle.ship(.init(name: "Cod", source: "HB", copyOf: "Keelboat|GoS")),
        )
    }
}
