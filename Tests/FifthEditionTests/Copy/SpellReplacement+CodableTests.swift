//
//  SpellReplacement+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpellReplacementCodableTests {
    @Test
    func `Decodes a replacement with one spell`() throws {
        #expect(try JSONDecoder().decode(SpellReplacement.self, from: Data("""
        {"replace": "{@spell fly}", "with": "{@spell sending}"}
        """.utf8)) == SpellReplacement("{@spell fly}", with: ["{@spell sending}"]))
    }

    @Test
    func `Codes a replacement with spells`() throws {
        try testCodable(json: """
        {"replace": "{@spell fly}", "with": ["{@spell sending}", "{@spell blink}"]}
        """, value: SpellReplacement("{@spell fly}", with: ["{@spell sending}", "{@spell blink}"]))
    }
}
