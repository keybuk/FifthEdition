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
    func `replaceTxt codes replace(_:in:) in the default properties`() throws {
        try testCodable(json: #"{"mode": "replaceTxt", "replace": "wolf", "with": "dog"}"#,
                        value: TextChange.replace(Replacement("wolf", replacement: "dog")))
    }

    @Test
    func `replaceTxt codes props, flags and tagInsensitive`() throws {
        let json = #"""
        {
            "mode": "replaceTxt",
            "replace": "^wolf",
            "with": "$1dog",
            "flags": "i",
            "props": [null, "name", "headerEntries", "caption", "colLabels"],
            "tagInsensitive": true
        }
        """#
        let pattern = try Pattern("^wolf", ignoresCase: true)
        try testCodable(json: json,
                        value: TextChange.replace(Replacement(pattern,
                                                              replacement: "$1dog",
                                                              isTagInsensitive: true),
                                                  in: [.text, .name, .headerEntries, .caption, .columnLabels]))
    }

    @Test
    func `replaceTxt codes the props of ships`() throws {
        let json = #"""
        {
            "mode": "replaceTxt",
            "replace": "wolf",
            "with": "dog",
            "props": ["hpNote", "items", "locomotion", "speed"]
        }
        """#
        try testCodable(
            json: json,
            value: TextChange.replace(
                Replacement("wolf", replacement: "dog"),
                in: [.hitPointsNote, .items, .locomotion, .speeds],
            ),
        )
    }

    @Test
    func `flags decode g as changing nothing`() throws {
        let json = #"{"mode": "replaceTxt", "replace": "wolf", "with": "dog", "flags": "gi"}"#
        let change = try JSONDecoder().decode(TextChange.self, from: Data(json.utf8))
        let pattern = try Pattern("wolf", ignoresCase: true)
        #expect(change == .replace(Replacement(pattern, replacement: "dog")))
    }

    @Test
    func `replaceName codes replace(_:in:) in the name`() throws {
        try testCodable(json: #"{"mode": "replaceName", "replace": "wolf", "with": "dog"}"#,
                        value: TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name]))
    }

    @Test
    func `scalarAddDc codes addToDC(_:)`() throws {
        try testCodable(json: #"{"mode": "scalarAddDc", "scalar": -2}"#, value: TextChange.addToDC(-2))
    }

    @Test
    func `scalarAddHit codes addToHit(_:)`() throws {
        try testCodable(json: #"{"mode": "scalarAddHit", "scalar": 1000}"#, value: TextChange.addToHit(1000))
    }

    @Test
    func `encoding throws on replaceVariables(_:)`() {
        let variables = CopyVariables(name: "Wolf", shortName: "the wolf", proficiencyBonus: 2)
        #expect(throws: EncodingError.self) {
            try JSONEncoder().encode(TextChange.replaceVariables(variables))
        }
    }

    @Test(arguments: [
        #"{"mode": "appendArr", "items": []}"#,
        #"{"mode": "replaceTxt", "replace": "(wolf", "with": "dog"}"#,
        #"{"mode": "replaceTxt", "replace": "wolf", "with": "dog", "flags": "m"}"#,
        #"{"mode": "replaceTxt", "replace": "wolf", "with": "dog", "props": ["rowLabels"]}"#,
    ])
    func `decoding throws on an unknown mode, pattern, flag or property`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(TextChange.self, from: Data(json.utf8))
        }
    }
}
