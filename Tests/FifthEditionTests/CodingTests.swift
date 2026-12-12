//
//  CodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/25.
//

import Foundation
import Testing
@testable import FifthEdition

struct DateCodingTests {
    @Test
    func `Date encoded in ISO8601 using configuration`() throws {
        try testCodable(
            json: """
            "2020-07-18"
            """,
            value: DateComponents(calendar: Calendar(identifier: .iso8601),
                                  year: 2020,
                                  month: 7,
                                  day: 18).date,
            configuration: .iso8601,
        )
    }
}

struct CodingValueTests {
    enum RingOfPower {
        case one
        case three
        case seven
        case nine
    }

    struct RingOfPowerCoding: Codable, CodingValue, Equatable {
        var value: RingOfPower

        init(_ value: RingOfPower) {
            self.value = value
        }

        init(from decoder: any Decoder) throws {
            let container = try decoder.singleValueContainer()
            let intValue = try container.decode(Int.self)
            value = switch intValue {
            case 1: .one
            case 3: .three
            case 7: .seven
            case 9: .nine
            default:
                throw DecodingError.dataCorruptedError(
                    in: container,
                    debugDescription: "Invalid value: \(intValue)",
                )
            }
        }

        func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            switch value {
            case .one: try container.encode(1)
            case .three: try container.encode(3)
            case .seven: try container.encode(7)
            case .nine: try container.encode(9)
            }
        }
    }

    @Test
    func `Implement Codable with ValueCoding`() throws {
        try testCodable(
            json: """
            3
            """,
            value: RingOfPowerCoding(.three),
        )
    }

    @Test
    func `init?(_:) returns nil when initialized with nil`() {
        #expect(RingOfPowerCoding(nil) == nil)
    }
}

struct DynamicCodingKeyTests {
    struct Hobbit: Equatable, Codable {
        var frodo: Int
        var bilbo: Int

        init(frodo: Int, bilbo: Int) {
            self.frodo = frodo
            self.bilbo = bilbo
        }

        typealias CodingKeys = DynamicCodingKey

        init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            frodo = try container.decode(Int.self, forKey: CodingKeys("frodo"))
            bilbo = try container.decode(Int.self, forKey: CodingKeys("bilbo"))
        }

        func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(frodo, forKey: CodingKeys("frodo"))
            try container.encode(bilbo, forKey: CodingKeys("bilbo"))
        }
    }

    @Test
    func `Implement Codable with DynamicCodingKey`() throws {
        try testCodable(
            json: """
            {
                "frodo": 33,
                "bilbo": 111
            }
            """,
            value: Hobbit(
                frodo: 33,
                bilbo: 111,
            ),
        )
    }
}

struct SetCodingTests {
    @Test
    func `Set encoded using configuration`() throws {
        try testCodable(
            json: """
            [
                "2020-07-18",
                "2021-12-18",
            ]
            """,
            value: Set([
                DateComponents(calendar: Calendar(identifier: .iso8601),
                               year: 2020,
                               month: 7,
                               day: 18).date,
                DateComponents(calendar: Calendar(identifier: .iso8601),
                               year: 2021,
                               month: 12,
                               day: 18).date,
            ]),
            configuration: .iso8601,
        )
    }
}
