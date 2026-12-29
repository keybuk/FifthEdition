//
//  OptionalFeatureType+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct OptionalFeatureTypeTagCodingTests {
    @Test(arguments: OptionalFeatureType.tags)
    func `Tagged optional feature types`(optionalFeatureType: OptionalFeatureType, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: optionalFeatureType,
            configuration: .tag,
        )
    }

    @Test
    func `Unknown tag is the name of a type of optional feature`() throws {
        try testCodable(
            json: """
            "SpideySense"
            """,
            value: OptionalFeatureType(rawValue: "SpideySense"),
            configuration: .tag,
        )
    }
}
