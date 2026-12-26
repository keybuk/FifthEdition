//
//  PantheonTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Testing
@testable import FifthEdition

struct PantheonCodableTests {
    @Test
    func `Known value`() throws {
        try testCodable(json: "\"Faerûnian\"", value: Pantheon.faerunian)
    }

    @Test
    func `Unknown value`() throws {
        try testCodable(json: "\"SpideySense\"", value: Pantheon(rawValue: "SpideySense"))
    }
}
