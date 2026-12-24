//
//  SpeedTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/12/26.
//

import Foundation
import Testing
@testable import FifthEdition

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
