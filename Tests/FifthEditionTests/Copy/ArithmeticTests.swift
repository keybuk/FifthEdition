//
//  ArithmeticTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct ArithmeticTests {
    @Test
    func `init(_:) parses numbers, names and operators`() throws {
        let arithmetic = try #require(Arithmetic("2.5 + str*-1000"))
        #expect(arithmetic.tokens == [.number(2.5),
                                      .operator("+"),
                                      .name("str"),
                                      .operator("*"),
                                      .operator("-"),
                                      .number(1000)])
    }

    @Test
    func `init(_:) fails on any other character`() {
        #expect(Arithmetic("(2 + 3)") == nil)
    }

    @Test(arguments: [
        ("2.5+str", 5.5),
        ("1+2*3", 7.0),
        ("8/2/2", 2.0),
        ("10-4-3", 3.0),
        ("-str", -3.0),
        ("+2", 2.0),
        ("str * -2", -6.0),
    ])
    func `result(with:) applies multiplication and division first`(string: String, result: Double) throws {
        let arithmetic = try #require(Arithmetic(string))
        #expect(arithmetic.result(with: ["str": 3]) == result)
    }

    @Test(arguments: ["", "2+", "2 3", "*2", "dex"])
    func `result(with:) is nil for invalid arithmetic or an unknown name`(string: String) throws {
        let arithmetic = try #require(Arithmetic(string))
        #expect(arithmetic.result(with: ["str": 3]) == nil)
    }
}
