//
//  String+TagsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Testing
@testable import FifthEdition

struct StringTagsTests {
    /// Returns the text of each tag range in a string.
    /// - Parameter string: String containing markup.
    /// - Returns: Text of the tags and variables in `string`.
    private func tags(_ string: String) -> [Substring] {
        string.tagRanges().map { string[$0] }
    }

    @Test
    func `text without tags has no ranges`() {
        #expect(tags("Just some text.") == [])
    }

    @Test
    func `tags between text`() {
        #expect(tags("Cast {@spell fireball|XPHB} at {@h}5.") == ["{@spell fireball|XPHB}", "{@h}"])
    }

    @Test
    func `nested tag is part of its outer tag`() {
        #expect(tags("{@b {@dice 1d6} fire} damage") == ["{@b {@dice 1d6} fire}"])
    }

    @Test
    func `variable`() {
        #expect(tags("{=amount1/v} eggs") == ["{=amount1/v}"])
    }

    @Test
    func `braces that are not tags`() {
        #expect(tags("a {b} c") == [])
    }

    @Test
    func `unclosed tag is not a tag`() {
        #expect(tags("a {@b c {@i d}") == [])
    }
}
