//
//  Psionic+PsionicType+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct PsionicTypeTagCodingTests {
    @Test(arguments: Psionic.PsionicType.tags)
    func `Tagged psionic types`(psionicType: Psionic.PsionicType, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: psionicType,
            configuration: .tag,
        )
    }

    @Test
    func `Unknown tag is the name of a type of psionic`() throws {
        try testCodable(
            json: """
            "SpideySense"
            """,
            value: Psionic.PsionicType(rawValue: "SpideySense"),
            configuration: .tag,
        )
    }
}
