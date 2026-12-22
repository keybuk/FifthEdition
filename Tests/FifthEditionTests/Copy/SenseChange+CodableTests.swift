//
//  SenseChange+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SenseChangeCodableTests {
    @Test
    func `Decodes adding a sense`() throws {
        #expect(try JSONDecoder().decode(SenseChange.self, from: Data("""
        {"mode": "addSenses", "senses": {"type": "darkvision", "range": 60}}
        """.utf8)) == .append([.sense(.darkvision, range: 60)]))
    }

    @Test
    func `Codes adding senses`() throws {
        try testCodable(json: """
        {"mode": "addSenses", "senses": [{"type": "darkvision", "range": 60}, {"type": "blindsight", "range": 10}]}
        """, value: SenseChange.append([.sense(.darkvision, range: 60), .sense(.blindsight, range: 10)]))
    }

    @Test
    func `Encoding throws on a sense with a note`() {
        #expect(throws: EncodingError.self) {
            try JSONEncoder().encode(SenseChange.append([.sense(.darkvision, range: 60, note: "SpideySense")]))
        }
    }

    @Test
    func `Unknown mode throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(SenseChange.self, from: Data("""
            {"mode": "removeSenses", "senses": {"type": "darkvision", "range": 60}}
            """.utf8))
        }
    }
}
