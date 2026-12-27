//
//  BastionFacility+SpaceTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct BastionFacilitySpaceComparableTests {
    static let ordered: [BastionFacility.Space] = [
        .cramped,
        .roomy,
        .vast,
        .init(rawValue: "atomic"),
        .init(rawValue: "titanic"),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: BastionFacility.Space) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: BastionFacility.Space),
        rhs: (offset: Int, element: BastionFacility.Space),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: BastionFacility.Space) {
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

struct BastionFacilitySpaceSizeTests {
    @Test(arguments: [
        (BastionFacility.Space.cramped, 4, 500, 20),
        (.roomy, 16, 1000, 45),
        (.vast, 36, 3000, 125),
    ])
    func `Known spaces have a size, cost and time`(space: BastionFacility.Space, squares: Int, gold: Int, days: Int) {
        #expect(space.squares == squares)
        #expect(space.basicCost == .copper(Double(gold * 100)))
        #expect(space.basicDays == days)
    }

    @Test
    func `Spaces used by homebrew have none`() {
        let space = BastionFacility.Space(rawValue: "titanic")
        #expect(space.squares == nil)
        #expect(space.basicCost == nil)
        #expect(space.basicDays == nil)
    }
}
