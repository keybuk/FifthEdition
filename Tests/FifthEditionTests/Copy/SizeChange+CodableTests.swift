//
//  SizeChange+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SizeChangeCodableTests {
    @Test
    func `Codes limiting the size`() throws {
        try testCodable(json: """
        {"mode": "maxSize", "max": "L"}
        """, value: SizeChange.limit(to: .large))
    }

    @Test
    func `Codes removing the note`() throws {
        try testCodable(json: #""remove""#, value: SizeChange.removeNote)
    }

    @Test(arguments: [#"{"mode": "minSize", "min": "L"}"#, #""clear""#])
    func `Unknown change throws`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(SizeChange.self, from: Data(json.utf8))
        }
    }
}
