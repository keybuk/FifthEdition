//
//  ActivationTimeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Testing
@testable import FifthEdition

struct ActivationTimeCodableTests {
    @Test
    func `Reaction time with condition`() throws {
        try testCodable(
            json: """
            {
                "number": 1,
                "unit": "reaction",
                "condition": "which you take when you see a creature casting a spell",
                "note": "a note"
            }
            """,
            value: ActivationTime(
                .reaction,
                number: 1,
                condition: "which you take when you see a creature casting a spell",
                note: "a note",
            ),
        )
    }

    @Test
    func `Bonus action time`() throws {
        try testCodable(
            json: """
            {
                "number": 1,
                "unit": "bonus"
            }
            """,
            value: ActivationTime(.bonusAction, number: 1),
        )
    }
}

struct ActivationTimeComparableTests {
    static let ordered: [ActivationTime] = [
        ActivationTime(.action),
        ActivationTime(.action, number: 1),
        ActivationTime(.action, number: 1, condition: "a condition"),
        ActivationTime(.action, number: 1, condition: "a condition", note: "a note"),
        ActivationTime(.action, number: 2),
        ActivationTime(.bonusAction, number: 1),
        ActivationTime(.reaction, number: 1),
        ActivationTime(.round, number: 1),
        ActivationTime(.minute, number: 1),
        ActivationTime(.minute, number: 10),
        ActivationTime(.hour, number: 1),
        ActivationTime(.hour, number: 8),
        ActivationTime(.special),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: ActivationTime) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: ActivationTime),
        rhs: (offset: Int, element: ActivationTime),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: ActivationTime) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }
}
