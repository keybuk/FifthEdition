//
//  ThreatRatingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ThreatRatingComparableTests {
    static let ordered: [ThreatRating] = [
        .init(.nuisance, levels: 1...4),
        .init(.deadly, levels: 1...4),
        .init(.nuisance, levels: 1...5),
        .init(.nuisance, levels: 5...10),
        .init(.setback, levels: 5...10),
        .init(.moderate, levels: 5...10),
        .init(.dangerous, levels: 5...10),
        .init(.nuisance),
        .init(.deadly),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: ThreatRating) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: ThreatRating),
        rhs: (offset: Int, element: ThreatRating),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: ThreatRating) {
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
