//
//  EffectDurationTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EffectDurationCodableTests {
    @Test
    func `Instant duration`() throws {
        try testCodable(
            json: """
            {
                "type": "instant"
            }
            """,
            value: EffectDuration(.instant),
        )
    }

    @Test
    func `Timed duration`() throws {
        try testCodable(
            json: """
            {
                "type": "timed",
                "duration": {
                    "type": "minute",
                    "amount": 10,
                    "upTo": true
                },
                "concentration": true
            }
            """,
            value: EffectDuration(.timed(0...10, .minute), isConcentration: true),
        )
    }

    @Test
    func `Timed duration without an amount`() throws {
        let value = try JSONDecoder().decode(EffectDuration.self, from: Data("""
        {
            "type": "timed",
            "duration": {
                "type": "round"
            }
        }
        """.utf8))
        #expect(value == EffectDuration(.timed(1...1, .round)))
    }

    @Test
    func `Timed duration that lasts exactly its amount`() throws {
        try testCodable(
            json: """
            {
                "type": "timed",
                "duration": {
                    "type": "hour",
                    "amount": 8
                }
            }
            """,
            value: EffectDuration(.timed(8...8, .hour)),
        )
    }

    @Test
    func `Timed duration without a duration`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(EffectDuration.self, from: Data("""
            {
                "type": "timed"
            }
            """.utf8))
        }
    }

    @Test
    func `Permanent duration`() throws {
        try testCodable(
            json: """
            {
                "type": "permanent"
            }
            """,
            value: EffectDuration(.permanent),
        )
    }

    @Test
    func `Permanent duration until ended`() throws {
        try testCodable(
            json: """
            {
                "type": "permanent",
                "ends": [
                    "dispel",
                    "trigger"
                ],
                "condition": "until dispelled"
            }
            """,
            value: EffectDuration(.until([.dispelled, .triggered]), condition: "until dispelled"),
        )
    }

    @Test
    func `Special duration`() throws {
        try testCodable(
            json: """
            {
                "type": "special"
            }
            """,
            value: EffectDuration(.special),
        )
    }
}

struct EffectDurationComparableTests {
    static let ordered: [EffectDuration] = [
        EffectDuration(.instant),
        EffectDuration(.instant, condition: "a condition"),
        EffectDuration(.timed(1...1, .minute)),
        EffectDuration(.timed(1...1, .minute), isConcentration: true),
        EffectDuration(.timed(1...1, .hour)),
        EffectDuration(.until([.dispelled])),
        EffectDuration(.permanent),
        EffectDuration(.special),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: EffectDuration) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: EffectDuration),
        rhs: (offset: Int, element: EffectDuration),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: EffectDuration) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }
}

struct EffectDurationLengthComparableTests {
    static let ordered: [EffectDuration.Length] = [
        .instant,
        .timed(1...1, .turn),
        .timed(0...1, .round),
        .timed(1...1, .round),
        .timed(10...10, .round),
        .timed(1...1, .minute),
        .timed(1...1, .hour),
        .timed(0...8, .hour),
        .timed(8...8, .hour),
        .timed(1...1, .day),
        .timed(1...1, .week),
        .timed(1...1, .month),
        .timed(1...1, .year),
        .until([.dispelled]),
        .until([.dispelled, .triggered]),
        .until([.triggered]),
        .permanent,
        .special,
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: EffectDuration.Length) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: EffectDuration.Length),
        rhs: (offset: Int, element: EffectDuration.Length),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: EffectDuration.Length) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }
}
