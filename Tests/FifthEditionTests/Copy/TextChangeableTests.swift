//
//  TextChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Testing
@testable import FifthEdition

struct TextChangeableTests {
    /// Returns a value with a change made to its text, through the protocol.
    /// - Parameters:
    ///   - value: Value to change.
    ///   - change: Change to make.
    /// - Returns: The changed value.
    private func applying<Value: TextChangeable>(_ change: TextChange, to value: Value) throws -> Value {
        try value.applying(change)
    }

    @Test
    func `String changes its text`() throws {
        #expect(try applying(.addToHit(1), to: "{@hit 1}") == "{@hit 2}")
    }

    @Test
    func `Entry changes its text`() throws {
        #expect(try applying(.addToHit(1), to: Entry.string("{@hit 1}")) == .string("{@hit 2}"))
    }
}
