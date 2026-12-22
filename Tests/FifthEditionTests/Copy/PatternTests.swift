//
//  PatternTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct PatternTests {
    @Test
    func `init(_:ignoresCase:) throws on an invalid pattern`() {
        // A string literal would make the pattern with init(stringLiteral:).
        let source = "(wolf"
        #expect(throws: CopyError.invalidPattern(source)) {
            try Pattern(source)
        }
    }

    @Test
    func `init(_:flags:) ignores case with the i flag`() throws {
        #expect(try Pattern("wolf", flags: "gi") == Pattern("wolf", ignoresCase: true))
        #expect(try Pattern("wolf", flags: "g") == Pattern("wolf"))
    }

    @Test
    func `init(_:flags:) throws on an unknown flag`() {
        #expect(throws: CopyError.invalidPattern("wolf")) {
            try Pattern("wolf", flags: "m")
        }
    }

    @Test
    func `init(stringLiteral:) sets source`() {
        let pattern: Pattern = "\\bwolf\\b"
        #expect(pattern.source == "\\bwolf\\b")
        #expect(pattern.ignoresCase == false)
    }

    @Test
    func `pattern matches with regard to case`() {
        let pattern: Pattern = "wolf"
        #expect("The Wolf".contains(pattern.regex) == false)
    }

    @Test
    func `pattern with ignoresCase matches without regard to case`() throws {
        let pattern = try Pattern("wolf", ignoresCase: true)
        #expect("The Wolf".contains(pattern.regex))
    }

    @Test
    func `word boundary matches as in JavaScript`() {
        let pattern: Pattern = "\\bwolf\\b"
        #expect("the wolf's bite".contains(pattern.regex))
        #expect("the werewolf".contains(pattern.regex) == false)
        #expect("the wolf-like".contains(pattern.regex))
    }

    @Test
    func `patterns with the same source and case are equal`() throws {
        #expect(Pattern("wolf") == Pattern("wolf"))
        #expect(Pattern("wolf").hashValue == Pattern("wolf").hashValue)
        #expect(try Pattern("wolf") != Pattern("wolf", ignoresCase: true))
        #expect(Pattern("wolf") != Pattern("dog"))
    }
}
