//
//  StatsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/12/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ArmorClassCodableTests {
    @Test
    func `Armor class encodes as array`() throws {
        try testCodable(
            json: """
            [
                15
            ]
            """,
            value: [
                ArmorClass.ac(15),
            ],
        )
    }

    @Test
    func `Armor class encodes from`() throws {
        try testCodable(
            json: """
            [
                {
                    "ac": 16,
                    "from": [
                        "natural armor"
                    ]
                }
            ]
            """,
            value: [
                ArmorClass.ac(16, from: ["natural armor"]),
            ],
        )
    }

    @Test
    func `Armor class encodes condition`() throws {
        try testCodable(
            json: """
            [
                13,
                {
                    "ac": 17,
                    "condition": "with mage armor",
                    "braces": true
                }
            ]
            """,
            value: [
                ArmorClass.ac(13),
                ArmorClass.ac(17,
                              condition: "with mage armor",
                              inParens: true),
            ],
        )
    }

    @Test
    func `Armor class encodes special`() throws {
        try testCodable(
            json: """
            [
                {
                    "special": "12 + your Intelligence modifier"
                }
            ]
            """,
            value: [
                ArmorClass.special("12 + your Intelligence modifier"),
            ],
        )
    }
}

struct ArmorClassComparableTests {
    @Test
    func `ac(:_) compare by value`() {
        #expect(ArmorClass.ac(11) < ArmorClass.ac(12))
    }

    @Test
    func `special(:_) compare by value`() {
        #expect(ArmorClass.special("a") < ArmorClass.special("b"))
    }

    @Test
    func `ac(:_) compares less than special(:_)`() {
        #expect(ArmorClass.ac(11) < ArmorClass.special("12"))
    }
}

struct ArmorClassInitTests {
    @Test
    func `init(integerLiteral:) sets ac`() {
        let armorClass: ArmorClass = 14
        #expect(armorClass == .ac(14))
    }

    @Test
    func `init(stringLiteral:) sets special`() {
        let armorClass: ArmorClass = "11 + the spell's level"
        #expect(armorClass == .special("11 + the spell's level"))
    }
}

struct HitPointsCodableTests {
    @Test
    func `Hit points encodes formula and calculated average`() throws {
        try testCodable(
            json: """
            {
                "formula": "2d8 + 3",
                "average": 12
            }
            """,
            value: HitPoints.hp(DiceNotation(.d8, count: 2, modifier: 3)),
        )
    }

    @Test
    func `Hit points encodes different average`() throws {
        try testCodable(
            json: """
            {
                "formula": "2d8 + 3",
                "average": 14
            }
            """,
            value: HitPoints.hp(DiceNotation(.d8, count: 2, modifier: 3), given: 14),
        )
    }

    @Test
    func `Hit points encodes unparseable notation as other`() throws {
        try testCodable(
            json: """
            {
                "formula": "coin toss",
                "average": 50
            }
            """,
            value: HitPoints.other(50, formula: "coin toss"),
        )
    }

    @Test
    func `Hit points encodes special`() throws {
        try testCodable(
            json: """
            {
                "special": "as summoner"
            }
            """,
            value: HitPoints.special("as summoner"),
        )
    }

    @Test
    func `Hit points encodes temporary`() throws {
        try testCodable(
            json: """
            {
                "formula": "2d8 + 3",
                "average": 12,
                "isTemporary": true
            }
            """,
            value: HitPoints.hp(DiceNotation(.d8, count: 2, modifier: 3), isTemporary: true),
        )
    }

    @Test
    func `Hit points encodes temporary special`() throws {
        try testCodable(
            json: """
            {
                "special": "3 times your Druid level",
                "isTemporary": true
            }
            """,
            value: HitPoints.special("3 times your Druid level", isTemporary: true),
        )
    }
}

struct HitPointsComparableTests {
    @Test
    func `hp(:_) compare by average`() {
        #expect(HitPoints.hp(DiceNotation(.d6, count: 4, modifier: 10))
            < HitPoints.hp(DiceNotation(.d8, count: 4, modifier: 10)))
    }

    @Test
    func `hp(:_) compare by average uses given`() {
        #expect(HitPoints.hp(DiceNotation(.d6, count: 4, modifier: 10), given: 14)
            < HitPoints.hp(DiceNotation(.d6, count: 4, modifier: 10)))
    }

    @Test
    func `other(:_) compare by average`() {
        #expect(HitPoints.other(14, formula: "coin toss") < HitPoints.other(15, formula: "coin toss"))
    }

    @Test
    func `hp(:_) compare to other(:_) by average`() {
        #expect(HitPoints.hp(DiceNotation(.d6, count: 4, modifier: 10))
            < HitPoints.other(25, formula: "coin toss"))
    }

    @Test
    func `hp(:_) compare to other(:_) by given average`() {
        #expect(HitPoints.hp(DiceNotation(.d6, count: 4, modifier: 10), given: 14)
            < HitPoints.other(15, formula: "coin toss"))
    }

    @Test
    func `other(:_) compare to hp(:_) by average`() {
        #expect(HitPoints.other(20, formula: "coin toss") <
            HitPoints.hp(DiceNotation(.d6, count: 4, modifier: 10)))
    }

    @Test
    func `other(:_) compare to hp(:_) by given average`() {
        #expect(HitPoints.other(10, formula: "coin toss") <
            HitPoints.hp(DiceNotation(.d6, count: 4, modifier: 10), given: 14))
    }

    @Test
    func `special(:_) compare by value`() {
        #expect(HitPoints.special("a") < HitPoints.special("b"))
    }

    @Test
    func `hp(:_) compares less than special(:_)`() {
        #expect(HitPoints.hp(DiceNotation(.d6, count: 4, modifier: 10)) < HitPoints.special("1"))
    }

    @Test
    func `other(:_) compares less than special(:_)`() {
        #expect(HitPoints.other(1, formula: "coin toss") < HitPoints.special("1"))
    }
}

struct HitPointsInitTests {
    @Test
    func `init(stringLiteral:) sets hp when parseable`() {
        let hitPoints: HitPoints = "4d6 + 10"
        #expect(hitPoints == .hp(DiceNotation(.d6, count: 4, modifier: 10)))
    }

    @Test
    func `init(stringLiteral:) sets special when not parseable`() {
        let hitPoints: HitPoints = "not valid"
        #expect(hitPoints == .special("not valid"))
    }
}

struct MovementCodableTests {
    @Test(arguments: Movement.allCases)
    func `Movement encodes rawValue`(movement: Movement) throws {
        try testCodable(
            json: """
            "\(movement.rawValue)"
            """,
            value: movement,
        )
    }
}

struct MovementCodingKeyTests {
    @Test(arguments: Movement.allCases)
    func `Movement encodes dictionary key`(movement: Movement) throws {
        try testCodable(
            json: """
            {
                "\(movement.rawValue)": 30
            }
            """,
            value: [
                movement: 30,
            ],
        )
    }
}

struct MovementComparableTests {
    @Test(arguments: zip(Movement.allCases, Movement.allCases.dropFirst()))
    func `Movement smaller than next`(a: Movement, b: Movement) {
        #expect(a < b)
    }
}

struct SpeedCodableTests {
    @Test
    func `Speed encodes as integer`() throws {
        try testCodable(
            json: """
            30
            """,
            value: Speed.speed(30),
        )
    }

    @Test
    func `Speed encodes condition in object`() throws {
        try testCodable(
            json: """
            {
                "number": 30,
                "condition": "(in bear form)"
            }
            """,
            value: Speed.speed(30, condition: "(in bear form)"),
        )
    }

    @Test
    func `Speed encodes walking speed as true`() throws {
        try testCodable(
            json: """
            true
            """,
            value: Speed.walkingSpeed,
        )
    }
}

struct SpeedComparableTests {
    @Test
    func `speed(:_) compare by value`() {
        #expect(Speed.speed(30) < Speed.speed(35))
    }

    @Test
    func `walkingSpeed compare equal`() {
        #expect((Speed.walkingSpeed < Speed.walkingSpeed) == false)
    }

    @Test
    func `speed(:_) compares less than walkingSpeed`() {
        #expect(Speed.speed(30) < Speed.walkingSpeed)
    }
}

struct SpeedInitTests {
    @Test
    func `init(integerLiteral:) sets speed`() {
        let speed: Speed = 30
        #expect(speed == .speed(30))
    }
}
