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
    func `Unknown mode throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(SizeChange.self, from: Data("""
            {"mode": "minSize", "min": "L"}
            """.utf8))
        }
    }
}
