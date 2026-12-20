//
//  StatusTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct StatusCodableTests {
    @Test(arguments: zip(["bloodied", "concentration", "surprised"], Status.allCases))
    func `Status as string`(rawValue: String, status: Status) throws {
        try testCodable(
            json: """
            "\(rawValue)"
            """,
            value: status,
        )
    }

    @Test
    func `Unknown status is encoded as rawValue`() throws {
        try testCodable(
            json: """
            "confused"
            """,
            value: Status(rawValue: "confused"),
        )
    }
}
