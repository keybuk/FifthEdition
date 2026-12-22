//
//  TextPatternTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct TextPatternTests {
    @Test
    func `init(_:ignoresCase:) throws on an invalid pattern`() {
        // A string literal would make the pattern with init(stringLiteral:).
        let source = "(wolf"
        #expect(throws: CopyError.invalidPattern(source)) {
            try TextPattern(source)
        }
    }

    @Test
    func `init(_:flags:) ignores case with the i flag`() throws {
        #expect(try TextPattern("wolf", flags: "gi") == TextPattern("wolf", ignoresCase: true))
        #expect(try TextPattern("wolf", flags: "g") == TextPattern("wolf"))
    }

    @Test
    func `init(_:flags:) throws on an unknown flag`() {
        #expect(throws: CopyError.invalidPattern("wolf")) {
            try TextPattern("wolf", flags: "m")
        }
    }

    @Test
    func `init(stringLiteral:) sets source`() {
        let pattern: TextPattern = "\\bwolf\\b"
        #expect(pattern.source == "\\bwolf\\b")
        #expect(pattern.ignoresCase == false)
    }

    @Test
    func `pattern matches with regard to case`() {
        let pattern: TextPattern = "wolf"
        #expect("The Wolf".contains(pattern.regex) == false)
    }

    @Test
    func `pattern with ignoresCase matches without regard to case`() throws {
        let pattern = try TextPattern("wolf", ignoresCase: true)
        #expect("The Wolf".contains(pattern.regex))
    }

    @Test
    func `word boundary matches as in JavaScript`() {
        let pattern: TextPattern = "\\bwolf\\b"
        #expect("the wolf's bite".contains(pattern.regex))
        #expect("the werewolf".contains(pattern.regex) == false)
        #expect("the wolf-like".contains(pattern.regex))
    }

    @Test
    func `patterns with the same source and case are equal`() throws {
        #expect(TextPattern("wolf") == TextPattern("wolf"))
        #expect(TextPattern("wolf").hashValue == TextPattern("wolf").hashValue)
        #expect(try TextPattern("wolf") != TextPattern("wolf", ignoresCase: true))
        #expect(TextPattern("wolf") != TextPattern("dog"))
    }
}
