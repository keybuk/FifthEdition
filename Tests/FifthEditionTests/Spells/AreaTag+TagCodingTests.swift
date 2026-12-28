//
//  AreaTag+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct AreaTagTagCodingTests {
    @Test(arguments: AreaTag.tags)
    func `Tagged area tags`(areaTag: AreaTag, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: areaTag,
            configuration: .tag,
        )
    }

    @Test
    func `Tagged area tags set`() throws {
        try testCodable(
            json: """
            [
                "ST",
                "C"
            ]
            """,
            value: Set<AreaTag>([
                .singleTarget,
                .cube,
            ]),
            configuration: .tag,
        )
    }
}
