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

    static let ordered: [ArmorClass] = [
        .ac(11),
        .ac(12),
        .ac(12, inParens: true),
        .ac(12, condition: "a"),
        .ac(12, condition: "b"),
        .ac(12, from: ["a"]),
        .ac(12, from: ["a"], condition: "a"),
        .ac(12, from: ["a", "b"]),
        .ac(12, from: ["b"]),
        .ac(13),
        .special("a"),
        .special("b"),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: ArmorClass) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: ArmorClass),
        rhs: (offset: Int, element: ArmorClass),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: ArmorClass) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }

    @Test
    func `Sorting gives the same order regardless of initial order`() {
        #expect(Self.ordered.reversed().sorted() == Self.ordered)
    }
}

struct ArmorClassFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `armorClass() formats ac`() {
        let armorClass = ArmorClass.ac(11)

        let formatter = ArmorClass.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "11")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.armorClass == armorClass)
    }

    @Test
    func `armorClass() formats from in parens`() {
        let armorClass = ArmorClass.ac(11, from: ["natural armor"])

        let formatter = ArmorClass.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "11 (natural armor)")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.armorClass == armorClass)
    }

    @Test
    func `armorClass() formats multiple from in list`() {
        let armorClass = ArmorClass.ac(11, from: ["natural armor", "leather armor"])

        let formatter = ArmorClass.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "11 (natural armor, leather armor)")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.armorClass == armorClass)
    }

    @Test
    func `armorClass() formats condition in parens`() {
        let armorClass = ArmorClass.ac(11, condition: "with mage armor", inParens: true)

        let formatter = ArmorClass.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "(11 with mage armor)")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.armorClass == armorClass)
    }

    @Test
    func `armorClass() formats condition without parens`() {
        let armorClass = ArmorClass.ac(11, condition: "plus 1 for each coven member")

        let formatter = ArmorClass.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "11 plus 1 for each coven member")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.armorClass == armorClass)
    }

    @Test
    func `armorClass() formats markup in from and condition`() throws {
        let armorClass = ArmorClass.ac(15,
                                       from: ["{@item studded leather armor|PHB}"],
                                       condition: "with {@spell mage armor}")

        let formatter = ArmorClass.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "15 (studded leather armor) with mage armor")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.armorClass == armorClass)

        let itemRange = try #require(attributed.range(of: "studded leather armor"))
        #expect(attributed[itemRange].reference == .content(.item, name: "studded leather armor", source: "PHB"))

        let spellRange = try #require(attributed.range(of: "mage armor"))
        #expect(attributed[spellRange].reference == .content(.spell, name: "mage armor", source: nil))
    }

    @Test
    func `armorClass() formats from and condition`() {
        let armorClass = ArmorClass.ac(11, from: ["natural armor"], condition: "plus 1 for each coven member")

        let formatter = ArmorClass.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "11 (natural armor) plus 1 for each coven member")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.armorClass == armorClass)
    }

    @Test
    func `armorClass() formats special`() {
        let armorClass = ArmorClass.special("11 + the spell's level")

        let formatter = ArmorClass.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "11 + the spell's level")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.armorClass == armorClass)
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

struct ArmorClassListFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `armorClasses() formats list of armor class`() throws {
        let armorClass: [ArmorClass] = [
            .ac(11),
            .ac(12, condition: "in bear form"),
        ]

        let formatter: ArmorClass.ListFormatStyle<[ArmorClass]> = .armorClasses().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "11, 12 in bear form")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)

        var range = try #require(attributed.range(of: "11"))
        #expect(attributed[range].armorClass == armorClass[0])

        range = try #require(attributed.range(of: "12 in bear form"))
        #expect(attributed[range].armorClass == armorClass[1])
    }

    @Test
    func `armorClasses() formats braces part without comma`() throws {
        let armorClass: [ArmorClass] = [
            .ac(12),
            .ac(14, condition: "with mage armor", inParens: true),
        ]

        let formatter: ArmorClass.ListFormatStyle<[ArmorClass]> = .armorClasses().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "12 (14 with mage armor)")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)

        var range = try #require(attributed.range(of: "12"))
        #expect(attributed[range].armorClass == armorClass[0])

        range = try #require(attributed.range(of: "14 with mage armor"))
        #expect(attributed[range].armorClass == armorClass[1])
    }

    @Test
    func `armorClasses() formats consecutive braces joined`() throws {
        let armorClass: [ArmorClass] = [
            .ac(12, from: ["natural armor"]),
            .ac(14, condition: "with mage armor", inParens: true),
        ]

        let formatter: ArmorClass.ListFormatStyle<[ArmorClass]> = .armorClasses().locale(Self.locale)
        let formatted = formatter.format(armorClass)
        #expect(formatted == "12 (natural armor; 14 with mage armor)")

        let attributed = formatter.attributed.format(armorClass)
        #expect(String(attributed.characters) == formatted)

        var range = try #require(attributed.range(of: "12"))
        #expect(attributed[range].armorClass == armorClass[0])

        range = try #require(attributed.range(of: "14 with mage armor"))
        #expect(attributed[range].armorClass == armorClass[1])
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

    static let ordered: [HitPoints] = [
        .other(10, formula: "coin toss"),
        .hp(DiceNotation(.d6, count: 4, modifier: 10), given: 14),
        .hp(DiceNotation(.d6, count: 4, modifier: 10), given: 14, isTemporary: true),
        .other(14, formula: "coin toss"),
        .other(14, formula: "coin toss", isTemporary: true),
        .other(14, formula: "dice roll"),
        .hp(DiceNotation(.d6, count: 4, modifier: 10)),
        .hp(DiceNotation(.d8, count: 4, modifier: 6)),
        .other(24, formula: "coin toss"),
        .hp(DiceNotation(.d8, count: 4, modifier: 10)),
        .special("a"),
        .special("a", isTemporary: true),
        .special("b"),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: HitPoints) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: HitPoints),
        rhs: (offset: Int, element: HitPoints),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: HitPoints) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }

    @Test
    func `Sorting gives the same order regardless of initial order`() {
        #expect(Self.ordered.reversed().sorted() == Self.ordered)
    }
}

struct HitPointsFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `hitPoints() formats notation and typical average`() throws {
        let notation = DiceNotation(.d12, count: 19, modifier: 133)
        let hitPoints = HitPoints.hp(notation)

        let formatter = HitPoints.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(hitPoints)
        #expect(formatted == "256 (19d12 + 133)")

        let attributed = formatter.attributed.format(hitPoints)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.hitPoints == hitPoints)

        let range = try #require(attributed.range(of: "19d12 + 133"))
        #expect(attributed[range].diceNotation == notation)
    }

    @Test
    func `hitPoints() formats notation and given average`() throws {
        let notation = DiceNotation(.d12, count: 19, modifier: 133)
        let hitPoints = HitPoints.hp(notation, given: 128)

        let formatter = HitPoints.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(hitPoints)
        #expect(formatted == "128 (19d12 + 133)")

        let attributed = formatter.attributed.format(hitPoints)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.hitPoints == hitPoints)

        let range = try #require(attributed.range(of: "19d12 + 133"))
        #expect(attributed[range].diceNotation == notation)
    }

    @Test
    func `hitPoints() formats other`() {
        let hitPoints = HitPoints.other(2, formula: "coin toss")

        let formatter = HitPoints.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(hitPoints)
        #expect(formatted == "2 (coin toss)")

        let attributed = formatter.attributed.format(hitPoints)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.hitPoints == hitPoints)
    }

    @Test
    func `hitPoints() formats special`() {
        let hitPoints = HitPoints.special("1")

        let formatter = HitPoints.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(hitPoints)
        #expect(formatted == "1")

        let attributed = formatter.attributed.format(hitPoints)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.hitPoints == hitPoints)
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

struct HitPointsIsTemporaryTests {
    @Test(arguments: [false, true])
    func `isTemporary returns hp value`(isTemporary: Bool) {
        let hitPoints = HitPoints.hp(DiceNotation(.d8, count: 2, modifier: 3), isTemporary: isTemporary)
        #expect(hitPoints.isTemporary == isTemporary)
    }

    @Test(arguments: [false, true])
    func `isTemporary returns other value`(isTemporary: Bool) {
        let hitPoints = HitPoints.other(2, formula: "coin toss", isTemporary: isTemporary)
        #expect(hitPoints.isTemporary == isTemporary)
    }

    @Test(arguments: [false, true])
    func `isTemporary returns special value`(isTemporary: Bool) {
        let hitPoints = HitPoints.special("3 times your Druid level", isTemporary: isTemporary)
        #expect(hitPoints.isTemporary == isTemporary)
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

    static let ordered: [Movement] = [
        .walk,
        .burrow,
        .climb,
        .fly,
        .swim,
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: Movement) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: Movement),
        rhs: (offset: Int, element: Movement),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: Movement) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }

    @Test
    func `Sorting gives the same order regardless of initial order`() {
        #expect(Self.ordered.reversed().sorted() == Self.ordered)
    }
}

struct MovementFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: Movement.allCases)
    func `movement() formats capitalized rawValue`(movement: Movement) {
        let formatter = Movement.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(movement)
        #expect(formatted == movement.rawValue.capitalized(with: Self.locale))

        let attributed = formatter.attributed.format(movement)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.movement == movement)
    }

    @Test(arguments: Movement.allCases)
    func `movement(case:) formats lowercased rawValue`(movement: Movement) {
        let formatter = Movement.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(movement)
        #expect(formatted == movement.rawValue.lowercased(with: Self.locale))

        let attributed = formatter.attributed.format(movement)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.movement == movement)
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

    static let ordered: [Speed] = [
        .speed(0),
        .speed(30),
        .speed(30, condition: "a"),
        .speed(30, condition: "b"),
        .speed(35),
        .walkingSpeed,
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: Speed) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: Speed),
        rhs: (offset: Int, element: Speed),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: Speed) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }

    @Test
    func `Sorting gives the same order regardless of initial order`() {
        #expect(Self.ordered.reversed().sorted() == Self.ordered)
    }
}

struct SpeedFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `speed() formats speed with unit`() {
        let speed = Speed.speed(30)

        let formatter = Speed.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(speed)
        #expect(formatted == "30 ft.")

        let attributed = formatter.attributed.format(speed)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.speed == speed)
    }

    @Test
    func `speed() formats condition`() {
        let speed = Speed.speed(35, condition: "(in bear form)")

        let formatter = Speed.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(speed)
        #expect(formatted == "35 ft. (in bear form)")

        let attributed = formatter.attributed.format(speed)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.speed == speed)
    }

    @Test
    func `speed() formats markup in condition`() throws {
        let speed = Speed.speed(60, condition: "(with {@spell haste})")

        let formatter = Speed.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(speed)
        #expect(formatted == "60 ft. (with haste)")

        let attributed = formatter.attributed.format(speed)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.speed == speed)

        let range = try #require(attributed.range(of: "haste"))
        #expect(attributed[range].reference == .content(.spell, name: "haste", source: nil))
    }

    @Test
    func `speed() formats walking speed`() {
        let speed = Speed.walkingSpeed

        let formatter = Speed.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(speed)
        #expect(formatted == "equal to your walking speed")

        let attributed = formatter.attributed.format(speed)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.speed == speed)
    }
}

struct SpeedInitTests {
    @Test
    func `init(integerLiteral:) sets speed`() {
        let speed: Speed = 30
        #expect(speed == .speed(30))
    }
}
