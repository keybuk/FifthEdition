//
//  HitPointsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/12/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct HitPointsCodableTests {
    @Test
    func `Hit points of a fixed number`() throws {
        try testCodable(json: "50", value: HitPoints.fixed(50))
    }

    @Test
    func `Hit points encodes formula and calculated average`() throws {
        try testCodable(
            json: """
            {
                "formula": "2d8 + 3",
                "average": 12
            }
            """,
            value: HitPoints.hp(.dice(.d8, count: 2) + 3),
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
            value: HitPoints.hp(.dice(.d8, count: 2) + 3, given: 14),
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
            value: HitPoints.hp(.dice(.d8, count: 2) + 3, isTemporary: true),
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
        #expect(HitPoints.hp(.dice(.d6, count: 4) + 10)
            < HitPoints.hp(.dice(.d8, count: 4) + 10))
    }

    @Test
    func `hp(:_) compare by average uses given`() {
        #expect(HitPoints.hp(.dice(.d6, count: 4) + 10, given: 14)
            < HitPoints.hp(.dice(.d6, count: 4) + 10))
    }

    @Test
    func `other(:_) compare by average`() {
        #expect(HitPoints.other(14, formula: "coin toss") < HitPoints.other(15, formula: "coin toss"))
    }

    @Test
    func `hp(:_) compare to other(:_) by average`() {
        #expect(HitPoints.hp(.dice(.d6, count: 4) + 10)
            < HitPoints.other(25, formula: "coin toss"))
    }

    @Test
    func `hp(:_) compare to other(:_) by given average`() {
        #expect(HitPoints.hp(.dice(.d6, count: 4) + 10, given: 14)
            < HitPoints.other(15, formula: "coin toss"))
    }

    @Test
    func `other(:_) compare to hp(:_) by average`() {
        #expect(HitPoints.other(20, formula: "coin toss") <
            HitPoints.hp(.dice(.d6, count: 4) + 10))
    }

    @Test
    func `other(:_) compare to hp(:_) by given average`() {
        #expect(HitPoints.other(10, formula: "coin toss") <
            HitPoints.hp(.dice(.d6, count: 4) + 10, given: 14))
    }

    @Test
    func `fixed(:_) compare by value`() {
        #expect(HitPoints.fixed(14) < HitPoints.fixed(15))
    }

    @Test
    func `special(:_) compare by value`() {
        #expect(HitPoints.special("a") < HitPoints.special("b"))
    }

    @Test
    func `hp(:_) compares less than special(:_)`() {
        #expect(HitPoints.hp(.dice(.d6, count: 4) + 10) < HitPoints.special("1"))
    }

    @Test
    func `other(:_) compares less than special(:_)`() {
        #expect(HitPoints.other(1, formula: "coin toss") < HitPoints.special("1"))
    }

    static let ordered: [HitPoints] = [
        .other(10, formula: "coin toss"),
        .hp(.dice(.d6, count: 4) + 10, given: 14),
        .hp(.dice(.d6, count: 4) + 10, given: 14, isTemporary: true),
        .other(14, formula: "coin toss"),
        .other(14, formula: "coin toss", isTemporary: true),
        .other(14, formula: "dice roll"),
        .fixed(14),
        .fixed(20),
        .hp(.dice(.d6, count: 4) + 10),
        .hp(.dice(.d8, count: 4) + 6),
        .other(24, formula: "coin toss"),
        .fixed(24),
        .hp(.dice(.d8, count: 4) + 10),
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
        let notation = Dice.dice(.d12, count: 19) + 133
        let hitPoints = HitPoints.hp(notation)

        let formatter = HitPoints.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(hitPoints)
        #expect(formatted == "256 (19d12 + 133)")

        let attributed = formatter.attributed.format(hitPoints)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.hitPoints == hitPoints)

        let range = try #require(attributed.range(of: "19d12 + 133"))
        #expect(attributed[range].dice == notation)
        #expect(attributed[range].roll == .hitPoints(notation, given: nil))
    }

    @Test
    func `hitPoints() formats notation and given average`() throws {
        let notation = Dice.dice(.d12, count: 19) + 133
        let hitPoints = HitPoints.hp(notation, given: 128)

        let formatter = HitPoints.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(hitPoints)
        #expect(formatted == "128 (19d12 + 133)")

        let attributed = formatter.attributed.format(hitPoints)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.hitPoints == hitPoints)

        let range = try #require(attributed.range(of: "19d12 + 133"))
        #expect(attributed[range].dice == notation)
        #expect(attributed[range].roll == .hitPoints(notation, given: 128))
    }

    @Test
    func `hitPoints() formats a fixed number without a formula`() {
        let hitPoints = HitPoints.fixed(1500)

        let formatter = HitPoints.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(hitPoints)
        #expect(formatted == "1,500")

        let attributed = formatter.attributed.format(hitPoints)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.hitPoints == hitPoints)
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
        #expect(hitPoints == .hp(.dice(.d6, count: 4) + 10))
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
        let hitPoints = HitPoints.hp(.dice(.d8, count: 2) + 3, isTemporary: isTemporary)
        #expect(hitPoints.isTemporary == isTemporary)
    }

    @Test(arguments: [false, true])
    func `isTemporary returns other value`(isTemporary: Bool) {
        let hitPoints = HitPoints.other(2, formula: "coin toss", isTemporary: isTemporary)
        #expect(hitPoints.isTemporary == isTemporary)
    }

    @Test
    func `isTemporary returns false for fixed`() {
        #expect(!HitPoints.fixed(50).isTemporary)
    }

    @Test(arguments: [false, true])
    func `isTemporary returns special value`(isTemporary: Bool) {
        let hitPoints = HitPoints.special("3 times your Druid level", isTemporary: isTemporary)
        #expect(hitPoints.isTemporary == isTemporary)
    }
}
