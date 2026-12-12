//
//  Date+ISO8601CodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/13/26.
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
