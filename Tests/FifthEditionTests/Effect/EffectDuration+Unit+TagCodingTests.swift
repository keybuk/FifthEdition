//
//  EffectDuration+Unit+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct EffectDurationUnitTagCodingTests {
    @Test(arguments: EffectDuration.Unit.tags)
    func `Tagged units`(unit: EffectDuration.Unit, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: unit,
            configuration: .tag,
        )
    }

    @Test
    func `Unknown tag is the name of a unit`() throws {
        try testCodable(
            json: """
            "SpideySense"
            """,
            value: EffectDuration.Unit(rawValue: "SpideySense"),
            configuration: .tag,
        )
    }
}
