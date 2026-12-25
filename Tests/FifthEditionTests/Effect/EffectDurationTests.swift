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
    func `Timed duration in a unit from homebrew`() throws {
        try testCodable(
            json: """
            {
                "type": "timed",
                "duration": {
                    "type": "SpideySense",
                    "amount": 1
                }
            }
            """,
            value: EffectDuration(.timed(1...1, .init(rawValue: "SpideySense"))),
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
    func `Permanent duration until ended in a way from homebrew`() throws {
        try testCodable(
            json: """
            {
                "type": "permanent",
                "ends": [
                    "SpideySense"
                ]
            }
            """,
            value: EffectDuration(.until([.init(rawValue: "SpideySense")])),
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

struct EffectDurationFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        (EffectDuration(.instant), "Instantaneous"),
        (EffectDuration(.timed(1...1, .turn)), "1 turn"),
        (EffectDuration(.timed(1...1, .round)), "1 round"),
        (EffectDuration(.timed(2...2, .round)), "2 rounds"),
        (EffectDuration(.timed(1...1, .minute)), "1 minute"),
        (EffectDuration(.timed(10...10, .minute)), "10 minutes"),
        (EffectDuration(.timed(1...1, .hour)), "1 hour"),
        (EffectDuration(.timed(8...8, .hour)), "8 hours"),
        (EffectDuration(.timed(1...1, .day)), "1 day"),
        (EffectDuration(.timed(7...7, .day)), "7 days"),
        (EffectDuration(.timed(1...1, .week)), "1 week"),
        (EffectDuration(.timed(2...2, .month)), "2 months"),
        (EffectDuration(.timed(1...1, .year)), "1 year"),
        (EffectDuration(.timed(1...1, .init(rawValue: "reaction"))), "1 reaction"),
        (EffectDuration(.timed(2...2, .init(rawValue: "reaction"))), "2 reactions"),
        (EffectDuration(.until([.dispelled])), "Until dispelled"),
        (EffectDuration(.until([.dispelled, .triggered])), "Until dispelled or triggered"),
        (EffectDuration(.until([.discharged])), "Until discharged"),
        (EffectDuration(.until([.dispelled, .init(rawValue: "cured")])), "Until dispelled or cured"),
        (EffectDuration(.permanent), "Permanent"),
        (EffectDuration(.special), "Special"),
    ])
    func `effectDuration formats length`(duration: EffectDuration, expected: String) {
        let formatter = EffectDuration.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(duration)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(duration)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.effectDuration == duration)
    }

    @Test(arguments: [
        (EffectDuration(.timed(0...1, .hour)), "Up to 1 hour"),
        (EffectDuration(.timed(0...10, .minute)), "Up to 10 minutes"),
    ])
    func `effectDuration formats length up to a time`(duration: EffectDuration, expected: String) {
        let formatter = EffectDuration.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(duration)
        #expect(formatted == expected)
    }

    @Test(arguments: [
        (EffectDuration(.timed(1...1, .minute), isConcentration: true), "Concentration, up to 1 minute"),
        (EffectDuration(.timed(0...10, .minute), isConcentration: true), "Concentration, up to 10 minutes"),
        (EffectDuration(.timed(1...1, .round), isConcentration: true), "Concentration, up to 1 round"),
        (EffectDuration(.special, isConcentration: true), "Concentration"),
    ])
    func `effectDuration formats concentration`(duration: EffectDuration, expected: String) {
        let formatter = EffectDuration.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(duration)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(duration)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.effectDuration == duration)
    }

    @Test
    func `effectDuration formats condition`() {
        let duration = EffectDuration(.until([.dispelled]), condition: "or the {@item gem|XPHB} is destroyed")
        let formatter = EffectDuration.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(duration)
        #expect(formatted == "Until dispelled (or the gem is destroyed)")
    }

    @Test
    func `effectDuration returns format style`() {
        let duration = EffectDuration(.timed(1...1, .hour))
        #expect(duration.formatted(.effectDuration.locale(Self.locale)) == "1 hour")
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
        .timed(1...1, .init(rawValue: "action")),
        .timed(1...1, .init(rawValue: "reaction")),
        .until([.dispelled]),
        .until([.dispelled, .triggered]),
        .until([.triggered]),
        .until([.init(rawValue: "cured")]),
        .until([.init(rawValue: "expended")]),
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

struct EffectDurationListFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `effectDurations() formats single duration`() {
        let duration = EffectDuration(.timed(1...1, .hour))
        let durations: Set<EffectDuration> = [duration]
        let formatter = EffectDuration.ListFormatStyle<Set<EffectDuration>>().locale(Self.locale)
        let formatted = formatter.format(durations)
        #expect(formatted == "1 hour")

        let attributed = formatter.attributed.format(durations)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.effectDuration == duration)
    }

    @Test
    func `effectDurations() formats durations in order followed by see below`() {
        let durations: Set<EffectDuration> = [EffectDuration(.timed(1...1, .hour)), EffectDuration(.instant)]
        let formatter = EffectDuration.ListFormatStyle<Set<EffectDuration>>().locale(Self.locale)
        let formatted = formatter.format(durations)
        #expect(formatted == "Instantaneous or 1 hour (see below)")

        let attributed = formatter.attributed.format(durations)
        #expect(String(attributed.characters) == formatted)
    }

    @Test
    func `effectDurations() returns format style`() {
        let durations: [EffectDuration] = [EffectDuration(.instant)]
        #expect(durations.formatted(.effectDurations().locale(Self.locale)) == "Instantaneous")
    }
}
