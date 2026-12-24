//
//  MovementTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/12/26.
//

import Foundation
import Testing
@testable import FifthEdition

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
