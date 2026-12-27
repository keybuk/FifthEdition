//
//  BastionFacility+HirelingCountTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct BastionFacilityHirelingCountComparableTests {
    static let ordered: [BastionFacility.HirelingCount] = [
        .init(.exact(1)),
        .init(.exact(2)),
        .init(.range(2...2)),
        .init(.range(2...4)),
        .init(.atLeast(2)),
        .init(.exact(3)),
        .init(.exact(4), space: .roomy),
        .init(.exact(1), space: .vast),
        .init(.atLeast(1), space: .vast),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: BastionFacility.HirelingCount) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: BastionFacility.HirelingCount),
        rhs: (offset: Int, element: BastionFacility.HirelingCount),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: BastionFacility.HirelingCount) {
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

struct BastionFacilityHirelingCountNumberComparableTests {
    static let ordered: [BastionFacility.HirelingCount.Number] = [
        .exact(1),
        .range(1...3),
        .exact(2),
        .range(2...2),
        .range(2...4),
        .atLeast(2),
        .exact(3),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: BastionFacility.HirelingCount.Number) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: BastionFacility.HirelingCount.Number),
        rhs: (offset: Int, element: BastionFacility.HirelingCount.Number),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: BastionFacility.HirelingCount.Number) {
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
