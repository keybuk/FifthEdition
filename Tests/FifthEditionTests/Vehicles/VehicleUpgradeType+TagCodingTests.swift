//
//  VehicleUpgradeType+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct VehicleUpgradeTypeTagCodingTests {
    @Test(arguments: VehicleUpgradeType.tags)
    func `Tagged values`(value: VehicleUpgradeType, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: value,
            configuration: .tag,
        )
    }
}
