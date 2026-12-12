//
//  Set+CodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/25.
//

import Foundation
import Testing
@testable import FifthEdition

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
