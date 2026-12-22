//
//  TextChange+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct TextChangeCodableTests {
    @Test
    func `replaceTxt decodes as replace(_:in:) in the default fields`() throws {
        let json = #"{"mode": "replaceTxt", "replace": "wolf", "with": "dog"}"#
        let change = try JSONDecoder().decode(TextChange.self, from: Data(json.utf8))
        #expect(change == .replace(Replacement("wolf", replacement: "dog")))
    }

    @Test
    func `replaceTxt decodes props, flags and tagInsensitive`() throws {
        let json = #"""
        {
            "mode": "replaceTxt",
            "replace": "^wolf",
            "with": "$1dog",
            "flags": "gi",
            "props": [null, "name", "headerEntries"],
            "tagInsensitive": true
        }
        """#
        let change = try JSONDecoder().decode(TextChange.self, from: Data(json.utf8))
        let pattern = try TextPattern("^wolf", ignoresCase: true)
        #expect(change == .replace(Replacement(pattern,
                                               replacement: "$1dog",
                                               isTagInsensitive: true),
                                   in: [.text, .name, .headerEntries]))
    }

    @Test
    func `replaceName decodes as replace(_:in:) in the name`() throws {
        let json = #"{"mode": "replaceName", "replace": "wolf", "with": "dog"}"#
        let change = try JSONDecoder().decode(TextChange.self, from: Data(json.utf8))
        #expect(change == .replace(Replacement("wolf", replacement: "dog"), in: [.name]))
    }

    @Test
    func `scalarAddDc decodes as addToDC(_:)`() throws {
        let json = #"{"mode": "scalarAddDc", "scalar": -2}"#
        #expect(try JSONDecoder().decode(TextChange.self, from: Data(json.utf8)) == .addToDC(-2))
    }

    @Test
    func `scalarAddHit decodes as addToHit(_:)`() throws {
        let json = #"{"mode": "scalarAddHit", "scalar": 1000}"#
        #expect(try JSONDecoder().decode(TextChange.self, from: Data(json.utf8)) == .addToHit(1000))
    }

    @Test(arguments: [
        #"{"mode": "appendArr", "items": []}"#,
        #"{"mode": "replaceTxt", "replace": "(wolf", "with": "dog"}"#,
        #"{"mode": "replaceTxt", "replace": "wolf", "with": "dog", "flags": "m"}"#,
        #"{"mode": "replaceTxt", "replace": "wolf", "with": "dog", "props": ["caption"]}"#,
    ])
    func `decoding throws on an unknown mode, pattern, flag or field`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(TextChange.self, from: Data(json.utf8))
        }
    }
}
