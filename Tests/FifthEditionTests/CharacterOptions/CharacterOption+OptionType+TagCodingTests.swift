//
//  CharacterOption+OptionType+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct CharacterOptionOptionTypeTagCodingTests {
    @Test(arguments: CharacterOption.OptionType.tags)
    func `Tagged values`(value: CharacterOption.OptionType, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: value,
            configuration: .tag,
        )
    }
}
