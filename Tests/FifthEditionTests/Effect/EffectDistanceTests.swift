//
//  EffectDistanceTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EffectDistanceCodableTests {
    @Test(arguments: [
        ("feet", EffectDistance.feet(10)),
        ("yards", .yards(10)),
        ("miles", .miles(10)),
        ("SpideySense", .custom(10, unit: "SpideySense")),
    ])
    func `Measured distance`(type: String, distance: EffectDistance) throws {
        try testCodable(
            json: """
            {
                "type": "\(type)",
                "amount": 10
            }
            """,
            value: distance,
        )
    }

    @Test(arguments: [
        ("self", EffectDistance.caster),
        ("touch", .touch),
        ("sight", .sight),
        ("plane", .plane),
        ("unlimited", .unlimited),
        ("SpideySense", .custom(nil, unit: "SpideySense")),
    ])
    func `Distance without an amount`(type: String, distance: EffectDistance) throws {
        try testCodable(
            json: """
            {
                "type": "\(type)"
            }
            """,
            value: distance,
        )
    }

    @Test
    func `Measured distance without an amount`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(EffectDistance.self, from: Data("""
            {
                "type": "feet"
            }
            """.utf8))
        }
    }
}

struct EffectDistanceFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        (EffectDistance.feet(1), "1 foot"),
        (EffectDistance.feet(60), "60 feet"),
        (EffectDistance.yards(1), "1 yard"),
        (EffectDistance.yards(30), "30 yards"),
        (EffectDistance.miles(1), "1 mile"),
        (EffectDistance.miles(500), "500 miles"),
        (EffectDistance.caster, "Self"),
        (EffectDistance.touch, "Touch"),
        (EffectDistance.sight, "Sight"),
        (EffectDistance.plane, "Unlimited on the same plane"),
        (EffectDistance.unlimited, "Unlimited"),
        (EffectDistance.custom(10, unit: "squares"), "10 squares"),
        (EffectDistance.custom(1000, unit: "squares"), "1,000 squares"),
        (EffectDistance.custom(nil, unit: "SpideySense"), "SpideySense"),
    ])
    func `effectDistance() formats distance`(distance: EffectDistance, expected: String) {
        let formatter = EffectDistance.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(distance)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(distance)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.effectDistance == distance)
    }

    @Test(arguments: [
        (EffectDistance.feet(15), "15-foot"),
        (EffectDistance.yards(30), "30-yard"),
        (EffectDistance.miles(1), "1-mile"),
        (EffectDistance.miles(5), "5-mile"),
        (EffectDistance.touch, "Touch"),
        (EffectDistance.custom(10, unit: "km"), "10-km"),
        (EffectDistance.custom(nil, unit: "SpideySense"), "SpideySense"),
    ])
    func `effectDistance(plural:) formats distance without a plural`(distance: EffectDistance, expected: String) {
        let formatter = EffectDistance.FormatStyle(plural: .unmarked).locale(Self.locale)
        let formatted = formatter.format(distance)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(distance)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.effectDistance == distance)
    }

    @Test
    func `effectDistance(plural:) returns format style`() {
        #expect(EffectDistance.feet(15).formatted(.effectDistance().locale(Self.locale)) == "15 feet")
        #expect(EffectDistance.feet(15).formatted(.effectDistance(plural: .unmarked).locale(Self.locale)) == "15-foot")
    }
}
