//
//  Card+SuitTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct CardSuitCodableTests {
    @Test
    func `Known value`() throws {
        try testCodable(json: "\"High Deck\"", value: Card.Suit.highDeck)
    }

    @Test
    func `Unknown value`() throws {
        try testCodable(json: "\"SpideySense\"", value: Card.Suit(rawValue: "SpideySense"))
    }
}

struct CardSuitComparableTests {
    static let ordered: [Card.Suit] = [
        .coins,
        .init(rawValue: "SpideySense"),
        .stars,
        .swords,
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: Card.Suit) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: Card.Suit),
        rhs: (offset: Int, element: Card.Suit),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: Card.Suit) {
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
