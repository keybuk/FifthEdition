//
//  ScriptTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ScriptCodableTests {
    @Test
    func `Script as string`() throws {
        try testCodable(
            json: """
            "Draconic"
            """,
            value: Script("Draconic"),
        )
    }
}

struct ScriptRawRepresentableTests {
    @Test
    func `init(rawValue:) sets rawValue`() {
        #expect(Script(rawValue: "Draconic").rawValue == "Draconic")
    }

    @Test
    func `init(_:) sets rawValue`() {
        #expect(Script("Draconic") == Script(rawValue: "Draconic"))
    }
}
