//
//  String+NamedTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct StringNamedTests {
    @Test
    func `name is the string`() {
        #expect("Claw".name == "Claw")
    }

    @Test
    func `setting name replaces the string`() {
        var text = "Claw"
        text.name = "Talon"
        #expect(text == "Talon")
    }
}
