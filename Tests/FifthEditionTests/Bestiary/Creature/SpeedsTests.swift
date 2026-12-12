//
//  SpeedsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CreatureSpeedsCodableTests {
    @Test
    func `Speeds encodes as object`() throws {
        try testCodable(
            json: """
            {
                "walk": 30,
                "fly": 40,
            }
            """,
            value: Creature.Speeds([
                .walk: [.speed(30)],
                .fly: [.speed(40)],
            ]),
        )
    }

    @Test
    func `Speeds encodes hover in object`() throws {
        try testCodable(
            json: """
            {
                "walk": 30,
                "fly": 40,
                "canHover": true
            }
            """,
            value: Creature.Speeds(
                [
                    .walk: [.speed(30)],
                    .fly: [.speed(40)],
                ],
                canHover: true,
            ),
        )
    }

    @Test
    func `Speeds encodes additional speeds as alternate`() throws {
        try testCodable(
            json: """
            {
                "walk": 30,
                "fly": 40,
                "alternate": {
                    "walk": [
                        {
                            "number": 35,
                            "condition": "(when raging)"
                        }
                    ],
                    "fly": [
                        {
                            "number": 45,
                            "condition": "(when raging)"
                        }
                    ]
                }
            }
            """,
            value: Creature.Speeds([
                .walk: [
                    .speed(30),
                    .speed(35, condition: "(when raging)"),
                ],
                .fly: [
                    .speed(40),
                    .speed(45, condition: "(when raging)"),
                ],
            ]),
        )
    }

    @Test
    func `Speeds encodes movement choice as choose`() throws {
        try testCodable(
            json: """
            {
                "walk": 30,
                "choose": {
                    "from": [
                        "climb",
                        "fly"
                    ],
                    "amount": 30,
                    "note": "(DM's choice)"
                }
            }
            """,
            value: Creature.Speeds(
                [
                    .walk: [.speed(30)],
                ],
                choose: [.climb, .fly],
                speed: 30,
                note: "(DM's choice)",
            ),
        )
    }

    @Test
    func `Speeds decodes integer as walking speed`() throws {
        try testCodable(
            json: """
            30
            """,
            value: Creature.Speeds([
                .walk: [.speed(30)],
            ]),
        )
    }

    @Test
    func `Speeds encodes hidden in object`() throws {
        try testCodable(
            json: """
            {
                "walk": 30,
                "fly": 40,
                "hidden": ["fly"]
            }
            """,
            value: Creature.Speeds(
                [
                    .walk: [.speed(30)],
                    .fly: [.speed(40)],
                ],
                hidden: [.fly],
            ),
        )
    }

    @Test
    func `Speeds encodes varies as string`() throws {
        try testCodable(
            json: """
            "Varies"
            """,
            value: Creature.Speeds.varies,
        )
    }

    @Test
    func `Speeds throws on unknown movement`() {
        let json = """
        {
            "walk": 30,
            "teleport": 40
        }
        """
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Creature.Speeds.self, from: #require(json.data(using: .utf8)))
        }
    }
}

struct CreatureSpeedsCollectionTests {
    @Test
    func `subscript(_:)`() {
        let speeds: Creature.Speeds = [
            .walk: [30],
            .fly: [40],
        ]
        #expect(speeds[.walk] == [.speed(30)])
        #expect(speeds[.fly] == [.speed(40)])
        #expect(speeds[.climb] == nil)
    }

    @Test
    func `isEmpty returns true for speeds`() {
        let speeds: Creature.Speeds = [:]
        #expect(speeds.isEmpty == true)
    }

    @Test
    func `isEmpty returns false if speeds`() {
        let speeds: Creature.Speeds = [
            .walk: [30],
            .fly: [40],
        ]
        #expect(speeds.isEmpty == false)
    }

    @Test
    func `isEmpty returns false if some speeds hidden`() {
        let speeds = Creature.Speeds(
            [
                .walk: [30],
                .fly: [40],
            ],
            hidden: [.fly],
        )
        #expect(speeds.isEmpty == false)
    }

    @Test
    func `isEmpty returns true if all speeds hidden`() {
        let speeds = Creature.Speeds(
            [
                .walk: [30],
                .fly: [40],
            ],
            hidden: [.walk, .fly],
        )
        #expect(speeds.isEmpty == true)
    }

    @Test
    func `isEmpty returns false if movement choice`() {
        let speeds = Creature.Speeds(choose: [.fly],
                                     speed: 30)
        #expect(speeds.isEmpty == false)
    }
}

struct CreatureSpeedsInitTests {
    @Test
    func `init(_:) sets speeds`() {
        let speeds = Creature.Speeds([
            .walk: [30],
            .fly: [40],
        ])
        #expect(speeds.speeds == [
            .walk: [.speed(30)],
            .fly: [.speed(40)],
        ])
    }

    @Test
    func `init(_:canHover:) sets speeds and canHover`() {
        let speeds = Creature.Speeds(
            [
                .walk: [30],
                .fly: [40],
            ],
            canHover: true,
        )
        #expect(speeds.speeds == [
            .walk: [.speed(30)],
            .fly: [.speed(40)],
        ])
        #expect(speeds.canHover == true)
    }

    @Test
    func `init(_:hidden:) sets speeds and hidden`() {
        let speeds = Creature.Speeds(
            [
                .walk: [30],
                .fly: [40],
            ],
            hidden: [.fly],
        )
        #expect(speeds.speeds == [
            .walk: [.speed(30)],
            .fly: [.speed(40)],
        ])
        #expect(speeds.hidden == [.fly])
    }

    @Test
    func `init(_:choose:speed:) sets speeds and choice`() {
        let speeds = Creature.Speeds(
            [
                .walk: [30],
            ],
            choose: [.climb, .fly],
            speed: 30,
            note: "(DM's choice)",
        )
        #expect(speeds.speeds == [
            .walk: [.speed(30)],
        ])
        #expect(speeds.chooseMovement == [.climb, .fly])
        #expect(speeds.choiceSpeed == .speed(30, condition: "(DM's choice)"))
    }

    @Test
    func `init(choose:speed:) sets choice`() {
        let speeds = Creature.Speeds(
            choose: [.climb, .fly],
            speed: 30,
            note: "(DM's choice)",
        )
        #expect(speeds.speeds == [:])
        #expect(speeds.chooseMovement == [.climb, .fly])
        #expect(speeds.choiceSpeed == .speed(30, condition: "(DM's choice)"))
    }

    @Test
    func `init(integerLiteral:) sets walking speed`() {
        let speeds: Creature.Speeds = 30
        #expect(speeds.speeds == [
            .walk: [.speed(30)],
        ])
    }

    @Test
    func `init(dictionaryLiteral:) sets speeds`() {
        let speeds: Creature.Speeds = [
            .walk: [.speed(30)],
            .fly: [.speed(40)],
        ]
        #expect(speeds.speeds == [
            .walk: [.speed(30)],
            .fly: [.speed(40)],
        ])
    }
}
