//
//  Array+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct ArrayChangeableTests {
    @Test
    func `applying(each:) changes each element`() throws {
        let texts = ["{@hit 1}", "{@hit 2}"]
        #expect(try texts.applying(each: .addToHit(1)) == ["{@hit 2}", "{@hit 3}"])
    }
}
