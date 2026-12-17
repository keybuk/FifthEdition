//
//  EffectRangeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EffectRangeCodableTests {
    @Test
    func `Special range`() throws {
        try testCodable(
            json: """
            {
                "type": "special"
            }
            """,
            value: EffectRange(.special),
        )
    }

    @Test
    func `Range with a distance`() throws {
        try testCodable(
            json: """
            {
                "type": "cone",
                "distance": {
                    "type": "feet",
                    "amount": 15
                }
            }
            """,
            value: EffectRange(.cone, distance: .feet(15)),
        )
    }
}

struct EffectRangeFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        (EffectRange(.point, distance: .feet(60)), "60 feet"),
        (EffectRange(.point, distance: .miles(1)), "1 mile"),
        (EffectRange(.point, distance: .caster), "Self"),
        (EffectRange(.point, distance: .touch), "Touch"),
        (EffectRange(.point, distance: .sight), "Sight"),
        (EffectRange(.point, distance: .unlimited), "Unlimited"),
        (EffectRange(.special), "Special"),
    ])
    func `effectRange() formats distance to a point`(range: EffectRange, expected: String) {
        let formatter = EffectRange.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(range)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(range)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.effectRange == range)
    }

    @Test(arguments: EffectShape.allCases.filter { $0 != .point && $0 != .special })
    func `effectRange() formats area as self`(shape: EffectShape) {
        let range = EffectRange(shape, distance: .feet(15))
        let formatter = EffectRange.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(range)
        #expect(formatted == "Self")

        let attributed = formatter.attributed.format(range)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.effectRange == range)
    }

    @Test(arguments: [
        (EffectRange(.cone, distance: .feet(15)), "Self (15-foot cone)"),
        (EffectRange(.cube, distance: .feet(30)), "Self (30-foot cube)"),
        (EffectRange(.cylinder, distance: .feet(10)), "Self (10-foot-radius cylinder)"),
        (EffectRange(.emanation, distance: .feet(10)), "Self (10-foot emanation)"),
        (EffectRange(.hemisphere, distance: .feet(10)), "Self (10-foot-radius hemisphere)"),
        (EffectRange(.line, distance: .feet(100)), "Self (100-foot line)"),
        (EffectRange(.radius, distance: .feet(10)), "Self (10-foot radius)"),
        (EffectRange(.radius, distance: .miles(5)), "Self (5-mile radius)"),
        (EffectRange(.sphere, distance: .feet(10)), "Self (10-foot-radius sphere)"),
    ])
    func `effectRange(area:) formats area after self`(range: EffectRange, expected: String) throws {
        let formatter = EffectRange.FormatStyle(area: .shown).locale(Self.locale)
        let formatted = formatter.format(range)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(range)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.effectRange == range)

        let distance = try #require(range.distance)
        let size = distance.formatted(.effectDistance(plural: .unmarked).locale(Self.locale))
        let distanceRange = try #require(attributed.range(of: size))
        #expect(attributed[distanceRange].effectDistance == distance)
    }

    @Test(arguments: [
        (EffectRange(.point, distance: .feet(60)), "60 feet"),
        (EffectRange(.point, distance: .caster), "Self"),
        (EffectRange(.cone), "Self"),
        (EffectRange(.special), "Special"),
    ])
    func `effectRange(area:) formats range without area`(range: EffectRange, expected: String) {
        let formatter = EffectRange.FormatStyle(area: .shown).locale(Self.locale)
        let formatted = formatter.format(range)
        #expect(formatted == expected)
    }

    @Test
    func `effectRange(area:distanceStyle:shapeStyle:) formats area in styles`() throws {
        let range = EffectRange(.cone, distance: .feet(15))
        let formatter = EffectRange.FormatStyle(
            area: .shown,
            distanceStyle: .effectDistance(plural: .internal),
            shapeStyle: .effectShape(case: .capitalized),
        )
        .locale(Self.locale)
        let formatted = formatter.format(range)
        #expect(formatted == "Self (15 feet Cone)")

        let attributed = formatter.attributed.format(range)
        let shapeRange = try #require(attributed.range(of: "Cone"))
        #expect(attributed[shapeRange].effectShape == .cone)
    }

    @Test
    func `effectRange(area:distanceStyle:shapeStyle:) returns format style`() {
        let range = EffectRange(.cone, distance: .feet(15))
        #expect(range.formatted(.effectRange().locale(Self.locale)) == "Self")
        #expect(range.formatted(.effectRange(area: .shown).locale(Self.locale)) == "Self (15-foot cone)")
    }
}
